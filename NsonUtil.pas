unit NsonUtil;

{$mode delphi}

interface

uses
  Classes,SysUtils;

type
  TNson = class
  public
    constructor Create;
    function LoadFromFile(sFilePath:String):boolean;
    procedure SaveToFile(sFilePath:String);
    procedure AddItem(sKey:String;sValue:String);
    procedure PrintData;
    function GetValue(sKey:String):String;
  private
    arrKeys : array of String;
    arrValues : array of String;
  end;

implementation

constructor TNson.Create;
begin
  inherited Create;
end;

function TNson.LoadFromFile(sFilePath:String):boolean;
var
  tTextFile : TextFile;
  sLine : string;
  iPos : integer;
begin
//Extract Data from file
if FileExists(sFilePath) then
begin
  Result := True;
  AssignFile(tTextFile,sFilePath);
  Reset(tTextFile);
  while not EOF(tTextFile) do
  begin
    Readln(tTextFile,sLine);
    iPos := POS(':',sLine);
    AddItem(Copy(sLine,1,iPos-1),Copy(sLine,iPos+1,iPos));
  end;
  CloseFile(tTextFile);
end
else Result := False;
end;

procedure TNson.SaveToFile(sFilePath:String);
var
  tTextFile : TextFile;
  sLine : string;
  i : integer;
begin
AssignFile(tTextFile,sFilePath);
Rewrite(tTextFile);
for i := low(arrKeys) to high(arrKeys) do
begin
  sLine := arrKeys[i]+':'+arrValues[i];
  writeln(tTextFile,sLine);
end;
CloseFile(tTextFile);
end;

procedure TNson.AddItem(sKey:String;sValue:String);
begin
  SetLength(arrKeys,Length(arrKeys)+1);
  SetLength(arrValues,Length(arrValues)+1);
  arrKeys[high(arrKeys)] := sKey;
  arrValues[high(arrValues)] := sValue;
end;

procedure TNson.PrintData;
var
  i : integer;
begin
  for i := low(arrKeys) to high(arrKeys) do
    writeln(arrKeys[i],':',arrValues[i])
end;

function TNson.GetValue(sKey:String):String;
var
  i : integer;
begin
  for i := low(arrKeys) to high(arrKeys) do
    if arrKeys[i] = sKey then 
    begin
      Result := arrValues[i];
      break;
    end;
end;

end.