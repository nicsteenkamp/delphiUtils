program TestNson;

uses
  Classes, NsonUtil;

var
  oTestData : NsonUtil.TNson;
  sPassed : string;
begin
  sPassed := '';
  oTestData := NsonUtil.TNson.Create;
  if oTestData.LoadFromFile('test.nson') then sPassed := sPassed + 'p' else sPassed := sPassed + 'f';

  if oTestData.GetValue('age') = '31' then sPassed := sPassed + 'p' else sPassed := sPassed + 'f';

  oTestData.SetValue('name','ben');
  if oTestData.GetValue('name') = 'ben' then sPassed := sPassed + 'p' else sPassed := sPassed + 'f';

  oTestData.SetValue('height','17');
  if oTestData.GetValue('height') = '17' then sPassed := sPassed + 'p' else sPassed := sPassed + 'f';

  oTestData.PrintData;
  oTestData.Free;
  writeln(sPassed);
end.