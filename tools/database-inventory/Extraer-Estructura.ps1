#requires -Version 5.1
<#
.SYNOPSIS
Extrae DDL MySQL de phpMyAdmin o mysqldump, sin ejecutar SQL.
.EXAMPLE
.\Extraer-Estructura.ps1 -Archivo 'D:\copias\empresa.sql.gz' -Salida '.\private\E002.sql'
.NOTES
Un esquema por archivo. Entrada UTF-8 (o -Codificacion windows-1252).
Usa bloques de 64 KiB y un limite por sentencia DDL, no por INSERT.
No sobrescribe. Salida privada para revision, no es una copia restaurable.
Con -IncluirRutinas incluye tambien procedimientos, funciones, triggers y eventos.
Los literales de vistas, rutinas, DEFAULT y ENUM pueden contener datos privados.
No admite modos de comillas no estandar, SQL arbitrario ni gzip concatenado.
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
if (-not ('Innova.DdlReader' -as [type])) {
Add-Type -Language CSharp -TypeDefinition @'
using System;
using System.IO;
using System.Text;
using System.Text.RegularExpressions;
using System.Collections.Generic;
namespace Innova {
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
   else if(sql.Length>0)skipped++;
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
 public string Extract(string src,string dst,Encoding enc,int max,bool routines){
  keep=routines;limit=max*1024*1024;
  string dir=Path.GetDirectoryName(dst);
  Directory.CreateDirectory(dir);
  string tmp=Path.Combine(dir,Path.GetRandomFileName());
  string stage=tmp+".part";
  int nt=0,nv=0,na=0,nr=0;
  try{
   using(FileStream fs=File.OpenRead(src))
   using(Stream raw=src.EndsWith(".gz",StringComparison.OrdinalIgnoreCase)?(Stream)new System.IO.Compression.GZipStream(fs,System.IO.Compression.CompressionMode.Decompress,true):fs)
   using(input=new StreamReader(raw,enc,true,65536))
   using(spool=new BinaryWriter(File.Open(tmp,FileMode.CreateNew,FileAccess.Write))){
    Parse();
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
$lector=New-Object Innova.DdlReader
$resumen=$lector.Extract($src,$dst,$enc,$MaxDDLMB,[bool]$IncluirRutinas)
[pscustomobject]@{Salida=$dst;Resumen=$resumen;Bytes=(Get-Item -LiteralPath $dst).Length}

