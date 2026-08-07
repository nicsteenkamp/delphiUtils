program TestNson;

uses
  Classes, NsonUtil;

var
  oTestData : NsonUtil.TNson;
begin
  oTestData := NsonUtil.TNson.Create;
  oTestData.LoadFromFile('test.nson');
  oTestData.PrintData;
  oTestData.SaveToFile('test2.nson');
  oTestData.Free;
end.