unit UMesesValores;

interface

uses
  System.DateUtils, System.SysUtils;


type
  TPagamento = record
    Valor: Double;
    Data: TDate;
  end;

var
  Pagamentos: array[0..11] of TPagamento;

function SetPagamento(Data: TDatetime; Valor: double): Boolean;
procedure ZerarPagamentos;

implementation

procedure ZerarPagamentos;
begin
  for var i := 0 to 11 do
  begin
    Pagamentos[i].Data := 0.0;
    Pagamentos[i].Valor := 0.0;
  end;
end;


function SetPagamento(Data: TDatetime; Valor: double): Boolean;
var
  MesAlvo: Integer;
begin
  if YearOf(Data) = YearOf(Now) then
  begin
    MesAlvo := MonthOf(Data) - 1;
    Pagamentos[MesAlvo].Data := Data;
    Pagamentos[MesAlvo].Valor := Valor;
  end;

  Result := True;
end;

end.

