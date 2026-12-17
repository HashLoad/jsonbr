unit UnitTests;

interface

uses
  DUnitX.TestFramework;

type
  [TestFixture]
  TTestJSONBr = class
  public
    [Setup]
    procedure Setup;
    [TearDown]
    procedure TearDown;
    // Sample Methods
    // Simple single Test
    [Test]
    procedure TestAddPair_1;
    [Test]
    procedure TestAddValue_1;
    [Test]
    procedure TestObject_Empty;
    [Test]
    procedure TestArray_Empty;
    [Test]
    procedure TestIso8601ToDateTime_DateOnly;
    [Test]
    procedure TestIso8601ToDateTime_DateTime;
    [Test]
    procedure TestIso8601ToDateTime_RoundTripDate;
    [Test]
    procedure TestIso8601ToDateTime_Invalid;
  end;

implementation

uses
  SysUtils,
  jsonbr,
  jsonbr.utils;

procedure TTestJSONBr.Setup;
begin
end;

procedure TTestJSONBr.TearDown;
begin
end;

procedure TTestJSONBr.TestAddPair_1;
var
  LResult: String;
const
  LJSON = '[{"ID":1,"Name":"Json"},[{"ID":2,"Name":"Json 2"},{"ID":3,"Name":"Json 3"}]]';
begin
  LResult := TJSONBr
               .BeginArray
                 .BeginObject
                   .AddPair('ID', 1)
                   .AddPair('Name', 'Json')
                 .EndObject
                 .BeginArray
                   .BeginObject
                     .AddPair('ID', 2)
                     .AddPair('Name', 'Json 2')
                   .EndObject
                   .BeginObject
                     .AddPair('ID', 3)
                     .AddPair('Name', 'Json 3')
                   .EndObject
                 .EndArray
               .EndArray
             .ToJSON;

  Assert.AreEqual(LResult, LJSON, 'Não gerou conforme valor da constante!');
end;

procedure TTestJSONBr.TestAddValue_1;
var
  LResult: String;
const
  LJSON = '{"nome":"Fulano","idade":90,"filmes_preferidos":["Pulp Fiction","Clube da Luta"],"contatos":{"telefone":"(11)91111-2222","emails":["fulano@gmail.com","fulano@yahoo.com"]}}';
begin
  LResult := TJSONBr
              .BeginObject
                .AddPair('nome', 'Fulano')
                .AddPair('idade', 90)
                .AddPairArray('filmes_preferidos', ['Pulp Fiction', 'Clube da Luta'])
                .BeginObject('contatos')
                  .AddPair('telefone', '(11)91111-2222')
                  .AddPairArray('emails', ['fulano@gmail.com', 'fulano@yahoo.com'])
                .EndObject
              .EndObject
            .ToJSON;

  Assert.AreEqual(LResult, LJSON, 'Não gerou conforme valor da constante!');
end;

procedure TTestJSONBr.TestArray_Empty;
var
  LResult: String;
const
  LJSON = '[]';
begin
  LResult := TJSONBr
               .BeginArray
               .EndArray
             .ToJSON;

  Assert.AreEqual(LResult, LJSON, 'Não gerou conforme valor da constante!');
end;

procedure TTestJSONBr.TestObject_Empty;
var
  LResult: String;
const
  LJSON = '{}';
begin
  LResult := TJSONBr
               .BeginObject
               .EndObject
             .ToJSON;

  Assert.AreEqual(LResult, LJSON, 'Não gerou conforme valor da constante!');
end;

procedure TTestJSONBr.TestIso8601ToDateTime_DateOnly;
var
  LResult: TDateTime;
begin
  LResult := Iso8601ToDateTime('2024-03-04', True);
  Assert.IsTrue(LResult = EncodeDate(2024, 3, 4),
    'Iso8601ToDateTime("2024-03-04") deveria retornar 04/03/2024, nao 0.');
end;

procedure TTestJSONBr.TestIso8601ToDateTime_DateTime;
var
  LResult: TDateTime;
begin
  LResult := Iso8601ToDateTime('2024-03-04T10:20:30', True);
  Assert.IsTrue(LResult = EncodeDateTime(2024, 3, 4, 10, 20, 30, 0),
    'Iso8601ToDateTime("2024-03-04T10:20:30") deveria preservar data e hora.');
end;

procedure TTestJSONBr.TestIso8601ToDateTime_RoundTripDate;
var
  LDate: TDateTime;
begin
  LDate := EncodeDate(2024, 3, 4);
  Assert.AreEqual(DateTimeToIso8601(Iso8601ToDateTime(DateTimeToIso8601(LDate, True), True), True),
    '2024-03-04', 'Round-trip de TDate "2024-03-04" falhou.');
end;

procedure TTestJSONBr.TestIso8601ToDateTime_Invalid;
begin
  Assert.IsTrue(Iso8601ToDateTime('xxx', True) = 0,
    'Iso8601ToDateTime("xxx") deveria retornar 0.');
end;

initialization
  TDUnitX.RegisterTestFixture(TTestJSONBr);

end.
