unit UfrmAtualizaContrib;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Vcl.ExtCtrls, Vcl.Grids, Vcl.Buttons, DateUtils,
  Vcl.DBGrids, Datasnap.DBClient, Vcl.StdCtrls, Vcl.ComCtrls, Vcl.Menus;

type
  TfrmAtualizaContrib = class(TForm)
    cds: TClientDataSet;
    DataSource1: TDataSource;
    dlgOpenImport: TOpenDialog;
    DBGrid1: TDBGrid;
    Panel1: TPanel;
    cdsNome: TStringField;
    cdsRegional: TStringField;
    cdsTipo: TStringField;
    cdsContrib1: TFloatField;
    cdsContrib2: TFloatField;
    cdsCheck: TStringField;
    cdsObs: TStringField;
    StatusBar1: TStatusBar;
    Button1: TButton;
    mmo1: TMemo;
    PopupMenu1: TPopupMenu;
    Excluir1: TMenuItem;
    btnAplicar: TButton;
    Panel2: TPanel;
    cdsAcao: TStringField;
    procedure FormShow(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Excluir1Click(Sender: TObject);
    procedure btnAplicarClick(Sender: TObject);
    procedure DBGrid1CellClick(Column: TColumn);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
  private
    { Private declarations }
    Aplicado: Variant;
    Periodo: string;
    TargetColumnIndex: Integer;

    procedure CriaContato;
    procedure VerificaSeExistem;
  public
    { Public declarations }
  end;

var
  frmAtualizaContrib: TfrmAtualizaContrib;

implementation

{$R *.dfm}

uses UExtrato, funcoes, UDM, UfrmEdit;


procedure TfrmAtualizaContrib.Button1Click(Sender: TObject);
begin
  Close;
end;

procedure TfrmAtualizaContrib.DBGrid1CellClick(Column: TColumn);
begin
  if UpperCase(Column.FieldName) = 'ACAO' then
    if Column.Field.AsString = 'Incluir' then
      CriaContato;
end;

procedure TfrmAtualizaContrib.CriaContato;
begin
  frmEdit.InsereContrib(
    cds.FieldByName('nome').AsString,
    cds.FieldByName('regional').AsString,
    cds.FieldByName('tipo').AsString);
end;



procedure TfrmAtualizaContrib.Excluir1Click(Sender: TObject);
begin
  cds.Delete;
end;

procedure TfrmAtualizaContrib.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if Aplicado = Null then
    CanClose := True
  else
    if not Aplicado then
      if MsgOk('Descartar?', 'Arquivo ainda não aplicado') then
        CanClose := True;;
end;

procedure TfrmAtualizaContrib.FormShow(Sender: TObject);
var
  CSV: TExtrato;
  incluidos, alterados: integer;

  Mes, Ano,
  Nome,
  Regional,
  Tipo,
  Check,
  Obs: string;

  Contrib1,
  Contrib2: double;

    function VerificaColunaMes(pMesAnoNum: string): boolean;
    begin
      Result := False;

      for var i := 1 to CSV.NumColunas do
        if CSV.NomeColuna(i) = pMesAnoNum then
        begin
          Result := True;
          Exit;
        end;
    end;

    procedure UpdateField(NomeCampo: string; Valor: variant);
    begin
      if Trim(Valor) <> '' then
        cds.FieldByName(NomeCampo).AsString := Valor;
    end;

    procedure Contrib(n: integer; var Contrib: Double);
    var
      str: string;
    begin
      str := CSV.ColunaPorNome(Periodo + '-' + IntToStr(n));
      try
        if str = '' then
          Contrib := 0.0
        else
          Contrib := StrToFloat(str);
      except
        Contrib := 0.0;
        Check := 'obs';
        Obs   :=  str;
      end;
    end;
begin
  if not dlgOpenImport.Execute then
    Exit;

  repeat
    Periodo := '';
    Mes := IntToStr(MonthOf(Now));
    if not InputQuery('Período', 'Mês:', Mes) then
      Break;

    Ano := IntToStr(YearOf(Now));
    if not InputQuery('Período', 'Ano:', Ano) then
      Break;

    try
      Periodo := '01/' + FormatFloat('00', StrToInt(Mes)) + '/' + FormatFloat('0000', StrToInt(Ano));
      StrToDate(Periodo);
      Periodo := Copy(Periodo, 4, 99);
    except
      ShowMessage('Erro no período');
      Periodo := '';
    end;
  until Periodo <> '';

  FormatSettings.ShortDateFormat :='dd/mm/yyyy';
  incluidos := 0;
  alterados := 0;
  Aplicado := Null;

  cds.Close;
  cds.CreateDataSet;
  cds.IndexFieldNames := 'nome';

  TargetColumnIndex := GetColumnIndexByFieldName(DBGrid1, 'Acao');

  CSV := TExtrato.Create(Self, dlgOpenImport.FileName, True, False);
  try
    if not VerificaColunaMes(Periodo+'-1') then
      raise Exception.Create('Coloque no título da coluna do mês o formato mm/aaaa-1');

    cds.DisableControls;
    cds.Filtered := False;

    while not CSV.Avanca do
    begin
      try
        if (Trim(CSV.Linha) <> '') and (CSV.ColunaPorNome('Nome') <> '') and (CSV.ColunaPorNome('Regional') <> '') then
        begin
          Nome     := CSV.Valor(CSV.ColunaPorNome('Nome'),        False,  ftString);
          Regional := CSV.Valor(CSV.ColunaPorNome('Regional'),    False,  ftString);
          Tipo     := CSV.Valor(CSV.ColunaPorNome('Tipo'),        False,  ftString);
          Check := '-';
          Obs   := '';

          Contrib(1, Contrib1);
          Contrib(2, Contrib2);

          if cds.Locate('Nome', Nome, []) then
          begin
            cds.Edit;
            inc(alterados);
          end
          else
          begin
            cds.Insert;
            inc(incluidos);
          end;

          UpdateField('Nome'      , Nome);
          UpdateField('Regional'  , Regional);
          UpdateField('Tipo'      , Tipo);
          UpdateField('Contrib1'  , Contrib1);
          UpdateField('Contrib2'  , Contrib2);
          UpdateField('Check'     , Check);
          UpdateField('obs' , Obs);

          cds.Post;
          statusbar1.SimpleText := IntToStr(CSV.Current) + '. Incluídos ' +IntToStr(incluidos) + '. Alterados ' +IntToStr(Alterados);
        end;
      except
        on E: Exception do
        begin
          mmo1.Lines.Add(E.Message + #13#10 + CSV.Linha);
          Continue;
        end;
      end;
    end;
  finally
    mmo1.Lines.Add(IntToStr(alterados) + ' alterados');
    mmo1.Lines.Add(IntToStr(incluidos) + ' incluídos');

    VerificaSeExistem;

    cds.Filtered := True;
    cds.EnableControls;
    CSV.Free;
    Aplicado := False;
  end;
end;

procedure TfrmAtualizaContrib.VerificaSeExistem;
begin
  cds.First;

  while not cds.Eof do
  begin
    if cds['check'] <> 'obs' then
      if DM.cdsContribuintes.Locate('nome', cds.FieldByName('nome').AsString, [loCaseInsensitive]) then
      begin
        cds.Edit;
        cds['check'] := 'ok';
        if cds['contrib1'] = 0.0 then
          cds['obs'] := DM.nxtblContribuintes.FieldByName('telefone').AsString;
        cds.Post;
      end
      else
      begin
        cds.Edit;
        cds['check'] := 'inexiste';
        cds['obs']   := 'Nome não localizado';
        cds['acao']  := 'Incluir';
        cds.Post;
      end;

    cds.Next;
  end;
end;

procedure TfrmAtualizaContrib.btnAplicarClick(Sender: TObject);
var
  Status: string;
  RecId: integer;
begin
  cds.First;

  while not cds.Eof do
  begin
    if DM.cdsContribuintes.Locate('nome', cds.FieldByName('nome').AsString, [loCaseInsensitive]) then
    begin
      RecId := DM.cdsContribuintes.FieldByName('REC_ID').AsInteger;
      DM.nxtblContribuintes.Locate('REC_ID', RecId, []);

      if cds['contrib1'] <> 0.0 then
        DM.AtualizaContribuicao(
          DM.cdsContribuintes.FieldByName('id_contrib').AsInteger,
          StrToDate('01/' + Periodo),
          cds.FieldByName('contrib1').AsFloat);

      if cds['contrib2'] <> 0.0 then
        DM.AtualizaContribuicao(
          DM.cdsContribuintes.FieldByName('id_contrib').AsInteger,
          StrToDate('10/' + Periodo),
          cds.FieldByName('contrib2').AsFloat);

      Status := AnsiUpperCase(cds.FieldByName('obs').AsString);

      DM.nxtblContribuintes.Edit;
      if Pos('CANCEL', Status) > 0 then
        DM.nxtblContribuintes.FieldByName('ID_STATUS').AsInteger := 2;
      if Pos('SUSPEN', Status) > 0 then
        DM.nxtblContribuintes.FieldByName('ID_STATUS').AsInteger := 3;
      if Pos('FALEC', Status) > 0 then
        DM.nxtblContribuintes.FieldByName('ID_STATUS').AsInteger := 5;

      DM.nxtblContribuintes.FieldByName('TAG').AsString := '';
      DM.nxtblContribuintes.Post;

      cds.Edit;
      cds['check'] := 'aplicado';
      if DM.nxtblContribuintes.FieldByName('ID_STATUS').AsInteger > 0 then
        cds['obs']   := 'Status=' + DM.nxtblContribuintes.FieldByName('ID_STATUS').AsString;
      cds.Post;
    end
    else
    begin
      cds.Edit;
      cds['check'] := 'inexiste';
      cds['obs']   := 'Nome não localizado';
      cds['acao']  := 'Incluir';
      cds.Post;
    end;

    cds.Next;
  end;

  Aplicado := True;
end;

end.
