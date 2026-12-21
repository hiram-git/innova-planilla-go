#requires -Version 5.1
<#
.SYNOPSIS
Extrae DDL MySQL de phpMyAdmin o mysqldump, sin ejecutar SQL.
.EXAMPLE
.\Extraer-Estructura-v2.ps1 -Archivo 'D:\copias\empresa.sql.gz' -Salida '.\private\E002.sql'
.NOTES
Un esquema por archivo. Entrada UTF-8 (o -Codificacion windows-1252).
Usa bloques de 64 KiB y un limite por sentencia DDL, no por INSERT.
No sobrescribe. Salida privada para revision, no es una copia restaurable.
Con -IncluirRutinas incluye tambien procedimientos, funciones, triggers y eventos.
Los literales de vistas, rutinas, DEFAULT y ENUM pueden contener datos privados.
No admite modos de comillas no estandar, ni SQL arbitrario. Soporta gzip concatenado.
#>
[CmdletBinding()]
param(
 [Parameter(Mandatory=$true,Position=0)][string]$Archivo,
 [Parameter(Mandatory=$true,Position=1)][string]$Salida,
 [switch]$IncluirRutinas,
 [ValidateRange(1,128)][int]$MaxDDLMB=8,
 [string]$Codificacion='utf-8'
)
$ErrorActionPreference='Stop'
$src=(Get-Item -LiteralPath $Archivo -ErrorAction Stop).FullName
$dst=$ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($Salida)
if ($src -notmatch '\.sql(\.gz)?$' -or $dst -notmatch '\.sql$') { throw 'Entrada .sql o .sql.gz y salida .sql obligatorias.' }
if (Test-Path -LiteralPath $dst) {throw 'La salida ya existe. Elija otro nombre.'}
$enc=[Text.Encoding]::GetEncoding($Codificacion,[Text.EncoderFallback]::ExceptionFallback,[Text.DecoderFallback]::ExceptionFallback)
if (-not ('InnovaV2.DdlReader' -as [type])) {
Add-Type -Language CSharp -TypeDefinition @'
using System;
using System.IO;
using System.Text;
using System.Text.RegularExpressions;
using System.Collections.Generic;
namespace InnovaV2 {

// Un flujo logico para todos los miembros gzip, incluso en .NET Framework.
// El buffer evita E/S de disco por byte. DeflateStream solo recibe un byte
// comprimido por lectura para no consumir el pie ni la cabecera siguiente.
abstract class InputOnly : Stream {
 public override bool CanRead{get{return true;}}
 public override bool CanSeek{get{return false;}}
 public override bool CanWrite{get{return false;}}
 public override long Length{get{throw new NotSupportedException();}}
 public override long Position{get{throw new NotSupportedException();}set{throw new NotSupportedException();}}
 public override long Seek(long p,SeekOrigin o){throw new NotSupportedException();}
 public override void SetLength(long n){throw new NotSupportedException();}
 public override void Write(byte[] b,int p,int n){throw new NotSupportedException();}
 public override void Flush(){}
}
sealed class CompressedFeed : InputOnly {
 readonly Stream source;
 public CompressedFeed(Stream s){source=s;}
 public override int Read(byte[] b,int p,int n){
  if(n==0)return 0;
  int x=source.ReadByte();
  if(x<0)throw new InvalidDataException("Fin prematuro en datos gzip.");
  b[p]=(byte)x;return 1;
 }
}
sealed class MultiGzip : InputOnly {
 readonly BufferedStream bytes;
 readonly CompressedFeed feed;
 System.IO.Compression.DeflateStream decoder;
 public int Count {get;private set;}
 bool done;
 uint size,crc;
 static readonly uint[] lookup=Build();
 static uint[] Build(){
  uint[] t=new uint[256];
  for(int i=0;i<256;i++){
   uint c=(uint)i;
   for(int j=0;j<8;j++)c=(c>>1)^((c&1)==1?0xedb88320u:0u);
   t[i]=c;
  }
  return t;
 }
 public MultiGzip(Stream s){bytes=new BufferedStream(s,65536);feed=new CompressedFeed(bytes);}
 InvalidDataException Bad(string msg){return new InvalidDataException("Gzip, miembro "+Count+": "+msg);}
 int ByteRequired(){int c=bytes.ReadByte();if(c<0)throw Bad("archivo incompleto");return c;}
 uint UInt32LE(){uint v=0;for(int i=0;i<32;i+=8)v|=(uint)ByteRequired()<<i;return v;}
 int HeaderByte(){int v=ByteRequired();crc=lookup[(crc^(uint)v)&255]^(crc>>8);return v;}
 bool Start(){
  int c=bytes.ReadByte();
  if(Count>0)while(c==0)c=bytes.ReadByte();
  if(c<0){if(Count==0)throw Bad("archivo vacio");done=true;return false;}
  Count++;crc=0xffffffffu;
  crc=lookup[(crc^(uint)c)&255]^(crc>>8);
  if(c!=31||HeaderByte()!=139||HeaderByte()!=8)throw Bad("cabecera invalida");
  int flags=HeaderByte();if((flags&224)!=0)throw Bad("flags invalidos");
  for(int i=0;i<6;i++)HeaderByte();
  if((flags&4)!=0){int n=HeaderByte()+256*HeaderByte();while(n-->0)HeaderByte();}
  if((flags&8)!=0)while(HeaderByte()!=0){}
  if((flags&16)!=0)while(HeaderByte()!=0){}
  if((flags&2)!=0 && (ByteRequired()+256*ByteRequired())!=((~crc)&65535))throw Bad("CRC de cabecera incorrecto");
  size=0;crc=0xffffffffu;
  decoder=new System.IO.Compression.DeflateStream(feed,System.IO.Compression.CompressionMode.Decompress,true);
  return true;
 }
 public override int Read(byte[] buffer,int offset,int count){
  int total=0;
  while(total<count && !done){
   if(decoder==null && !Start())break;
   int n=decoder.Read(buffer,offset+total,count-total);
   if(n==0){
    decoder.Dispose();decoder=null;
    uint expected=UInt32LE(),length=UInt32LE();
    if(expected!=~crc || length!=size)throw Bad("CRC o longitud incorrecta");
    continue;
   }
   for(int i=offset+total;i<offset+total+n;i++)crc=lookup[(crc^buffer[i])&255]^(crc>>8);
   size=unchecked(size+(uint)n);total+=n;
  }
  return total;
 }
 protected override void Dispose(bool disposing){
  if(disposing){if(decoder!=null)decoder.Dispose();bytes.Dispose();}
  base.Dispose(disposing);
 }
}

public sealed class DdlReader {
 const RegexOptions Opt=RegexOptions.IgnoreCase|RegexOptions.CultureInvariant;
 const string Id=@"(?:`(?:``|[^`])+`|[A-Za-z0-9_$]+)";
 const string Name=Id+@"(?:\s*\.\s*"+Id+@")?";
 const string Quote=@"'(?:\\[\s\S]|''|[^'\\])*'|""(?:\\[\s\S]|""""|[^""\\])*""";
 const string User=@"(?:`[^`]*`|'[^']*'|[a-z0-9_%.$-]+)";
 static readonly Regex Header=new Regex(@"^CREATE\s+(?:OR\s+REPLACE\s+)?(?:ALGORITHM\s*=\s*\w+\s+)?(?:DEFINER\s*=\s*(?:"+User+@"\s*@\s*"+User+@"|CURRENT_USER(?:\(\))?)\s+)?(?:SQL\s+SECURITY\s+(?:DEFINER|INVOKER)\s+)?(TABLE|VIEW|PROCEDURE|FUNCTION|TRIGGER|EVENT)\s+(?:IF\s+NOT\s+EXISTS\s+)?("+Name+@")",Opt);
 static readonly Regex Def=new Regex(@"\bDEFINER\s*=\s*(?:"+User+@"\s*@\s*"+User+@"|CURRENT_USER(?:\(\))?)\s+",Opt);
 static readonly Regex Clean=new Regex(@"(?<comment>\bCOMMENT\s*(?:=\s*)?(?:"+Quote+@"))|(?<seq>\bAUTO_INCREMENT\s*=\s*\d+)|`(?:``|[^`])*`|"+Quote,Opt);
 static readonly Regex Mask=new Regex(@"`(?:``|[^`])*`|"+Quote);
 static readonly Regex Alter=new Regex(@"^ALTER\s+TABLE\s+("+Name+@")\s+(?:ADD|MODIFY|CHANGE|ALTER|CONVERT|ENGINE|DEFAULT|RENAME|DROP)\b",Opt);
 static readonly Regex Index=new Regex(@"^CREATE\s+(?:(?:UNIQUE|FULLTEXT|SPATIAL)\s+)?INDEX\s+"+Id+@"\s+(?:USING\s+\w+\s+)?ON\s+("+Name+@")",Opt);
 readonly HashSet<string> views=new HashSet<string>();
 readonly HashSet<string> tables=new HashSet<string>();
 readonly Dictionary<string,int> last=new Dictionary<string,int>();
 readonly StringBuilder buf=new StringBuilder();
 StreamReader input; BinaryWriter spool;
 int limit,line=1,seq,omitted,skipped; bool keep,discard,word,exec;
 string delim=";";
 static string Key(string s){return Regex.Replace(s.Replace("`",""),@"\s*\.\s*",".");}
 Exception Error(string why){return new InvalidDataException(why+" (linea aprox. "+line+").");}
 int Next(){int c=input.Read();if(c==10)line++;return c;}
 void Append(char c){
  if(discard)return;
  if(buf.Length==0 && Char.IsWhiteSpace(c))return;
  if(!word && !Char.IsLetter(c)){
   string w=buf.ToString().ToUpperInvariant();
   if(w!="ALTER" && w!="CREATE" && w!="DELIMITER"){discard=true;buf.Clear();return;}
   word=true;
  }
  if(buf.Length>=limit)throw Error("DDL mayor que el limite configurado");
  buf.Append(c);
 }
 void Save(string typ,string name,string sql){
  seq++;string key=Key(name);
  if(typ=="VIEW"){views.Add(key);last[key]=seq;}
  if(typ=="TABLE" && !tables.Add(key))throw Error("Tabla repetida. Use un esquema por archivo");
  spool.Write(typ);spool.Write(key);spool.Write(sql);
 }
 void Finish(){
  if(!discard && buf.Length>0){
   string sql=buf.ToString().Trim();
   Match h=Header.Match(sql),a=Alter.Match(sql),ix=Index.Match(sql);
   string typ="",name="";
   if(h.Success){
    typ=h.Groups[1].Value.ToUpperInvariant();name=h.Groups[2].Value;
    sql=Def.Replace(h.Value,"",1)+sql.Substring(h.Length);
   }else if(a.Success){typ="ALTER";name=a.Groups[1].Value;}
   else if(ix.Success){typ="INDEX";name=ix.Groups[1].Value;}
   if(typ=="TABLE" || typ=="ALTER" || typ=="INDEX"){
    if(typ=="TABLE" && !Regex.IsMatch(sql.Substring(h.Length),@"^\s*\("))throw Error("CREATE TABLE sin columnas explicitas");
    sql=Clean.Replace(sql,delegate(Match m){return m.Groups["comment"].Success||m.Groups["seq"].Success?" ":m.Value;});
    if(Regex.IsMatch(Mask.Replace(sql,"_"),@"\b(?:SELECT|INSERT|REPLACE\s+INTO|LOAD\s+DATA|VALUES\s+ROW)\b",Opt))throw Error("DDL mixto no admitido");
    Save(typ,name,sql);
   }else if(typ=="VIEW" || (keep && typ!=""))Save(typ,name,sql);
   else if(typ!="")omitted++;
   else if(Regex.IsMatch(sql,@"^(CREATE|ALTER)\b",Opt))skipped++;
  }
  discard=false;word=false;buf.Clear();
 }
 void Parse(){
  int n;
  while((n=Next())!=-1){
   char c=(char)n;
   if(exec && c=='*' && input.Peek()=='/'){Next();exec=false;Append(' ');continue;}
   if(c==delim[0] && (delim.Length==1 || input.Peek()==delim[1])){
    int i=1;
    while(i<delim.Length && input.Peek()==delim[i]){Next();i++;}
    if(i==delim.Length){Finish();continue;}
    for(int j=0;j<i;j++)Append(delim[j]);continue;
   }
   if(c=='#' || (c=='-' && input.Peek()=='-')){
    if(c=='-'){
     Next(); if(input.Peek()>32){Append('-');Append('-');continue;}
    }
    while((n=Next())!=-1 && n!='\n'){} Append('\n');continue;
   }
   if(c=='/' && input.Peek()=='*'){
    Next();
    if(input.Peek()=='!'){
     Next();exec=true;
     while(input.Peek()>='0' && input.Peek()<='9')Next();
    }else{
     while((n=Next())!=-1 && !(n=='*' && input.Peek()=='/')){}
     if(n<0)throw Error("Comentario incompleto");Next();
    }
    Append(' ');continue;
   }
   if(c=='\'' || c=='"' || c=='`'){
    Append(c);
    while((n=Next())!=-1){
     char q=(char)n;if(!discard)Append(q);
     if(q=='\\' && c!='`'){int b=Next();if(b<0)throw Error("Escape incompleto");if(!discard)Append((char)b);}
     else if(q==c){if(input.Peek()!=c)break;Next();if(!discard)Append(c);}
    }
    if(n<0)throw Error("Cadena incompleta");continue;
   }
   if(!word && !discard && buf.Length==9 && Char.IsWhiteSpace(c) && buf.ToString().Equals("DELIMITER",StringComparison.OrdinalIgnoreCase)){
    buf.Clear();if(c=='\n')throw Error("Delimitador vacio");
    while((n=Next())!=-1 && n!='\n'){if(buf.Length>64)throw Error("DELIMITER invalido");buf.Append((char)n);}
    delim=buf.ToString().Trim();buf.Clear();
    if(!Regex.IsMatch(delim,@"^[;$/|!@%~^:]{1,16}$"))throw Error("DELIMITER no admitido");
    continue;
   }
   if(!discard)Append(c);
  }
  if(exec || discard || buf.Length>0)throw Error("Fin de archivo inesperado");
 }
 public int MiembrosGzip {get; private set;}
 public string Extract(string src,string dst,Encoding enc,int max,bool routines){
  keep=routines;limit=max*1024*1024;
  string dir=Path.GetDirectoryName(dst);
  Directory.CreateDirectory(dir);
  string tmp=Path.Combine(dir,Path.GetRandomFileName());
  string stage=tmp+".part";
  int nt=0,nv=0,na=0,nr=0;
  try{
   using(FileStream fs=File.OpenRead(src))
   using(Stream raw=src.EndsWith(".gz",StringComparison.OrdinalIgnoreCase)?(Stream)new MultiGzip(fs):fs)
   using(input=new StreamReader(raw,enc,true,65536))
   using(spool=new BinaryWriter(File.Open(tmp,FileMode.CreateNew,FileAccess.Write))){
    Parse();
    if(raw is MultiGzip)MiembrosGzip=((MultiGzip)raw).Count;
   }
   using(BinaryReader rd=new BinaryReader(File.OpenRead(tmp)))
   using(StreamWriter wr=new StreamWriter(File.Open(stage,FileMode.CreateNew,FileAccess.Write),new UTF8Encoding(false))){
    wr.WriteLine("-- INNOVA | DDL privado para inspeccion. No ejecutar automaticamente.");
    for(int i=1;i<=seq;i++){
     string t=rd.ReadString(),key=rd.ReadString(),s=rd.ReadString();
     if(t=="VIEW"){if(last[key]!=i)continue;nv++;}
     else if(t=="TABLE"||t=="ALTER"||t=="INDEX"){
      if(views.Contains(key))continue;
      if(t=="TABLE")nt++;else na++;
     }else{
      nr++;string sep="$$";while(s.Contains(sep))sep+="$";
      wr.WriteLine("DELIMITER "+sep);wr.WriteLine(s+sep);wr.WriteLine("DELIMITER ;");continue;
     }
     wr.WriteLine(s+";\n");
    }
    if(nt+na+nv+nr==0)throw Error("No hay DDL compatible");
   }
   File.Move(stage,dst);
   return String.Format("Tablas={0}, vistas={1}, ALTER/INDEX={2}, programables={3}, programables omitidos={4}, otros CREATE/ALTER omitidos={5}",nt,nv,na,nr,omitted,skipped);
  }finally{if(File.Exists(tmp))File.Delete(tmp);if(File.Exists(stage))File.Delete(stage);}
 }
}
}
'@
}
$lector=New-Object InnovaV2.DdlReader
$resumen=$lector.Extract($src,$dst,$enc,$MaxDDLMB,[bool]$IncluirRutinas)
[pscustomobject]@{Salida=$dst;MiembrosGzip=$lector.MiembrosGzip;Resumen=$resumen;Bytes=(Get-Item -LiteralPath $dst).Length}

