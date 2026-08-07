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
    procedure SetValue(sKey,sValue:String);
    procedure PrintData;
    function GetValue(sKey:String):String;
    function KeyInData(sKey:String):Boolean;
  private
    arrKeys : array of String;
    arrValues : array of String;
    function Search(sKey:String):integer;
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
      if sline[1] = '#' then continue;
      iPos := POS(':',sLine);
      SetValue(Copy(sLine,1,iPos-1),Copy(sLine,iPos+1,iPos));
    end;
    CloseFile(tTextFile);
  end
  else 
    Result := False;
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

procedure TNson.SetValue(sKey:String;sValue:String);
var
  index : integer;
begin
  index := Search(sKey);
  if index <> -1 then
    arrValues[index] := sValue
  else
  begin
    SetLength(arrKeys,Length(arrKeys)+1);
    SetLength(arrValues,Length(arrValues)+1);
    arrKeys[high(arrKeys)] := sKey;
    arrValues[high(arrValues)] := sValue;
  end;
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
  index : integer;
begin
  Result := '';
  index := Search(sKey);
  if index <> -1 then
    Result := arrValues[index];
end;

function TNson.KeyInData(sKey:String):Boolean;
begin
  Result := (Search(sKey) <> -1)  
end;

function TNson.Search(sKey:string):integer;
var
  i:integer;
begin
  //Result is -1 if the key is not found inside the list
  Result := -1;
  for i := low(arrKeys) to high(arrKeys) do
    if arrKeys[i] = sKey then 
    begin
      Result := i;
      break;
    end;
end;

end.