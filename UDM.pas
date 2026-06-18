unit UDM;

interface

uses
  System.SysUtils, System.Classes, Data.DB, Datasnap.DBClient, Vcl.Forms, Vcl.DBGrids, System.DateUtils,
  Vcl.Dialogs, System.Variants, System.StrUtils, Datasnap.Provider,
  nxsqlEngine, nxsdServerEngine, nxsrServerEngine, nxseAllEngines,
  nxllComponent, nxdb, nxsrSqlEngineBase;

type
  ECritDados = class(Exception);

  TDM = class(TDataModule)
    nxSession: TnxSession;
    nxDatabase: TnxDatabase;
    nxServer: TnxServerEngine;
    nxTransactionContext: TnxTransContext;
    nxSqlEngine: TnxSqlEngine;
    nxQuery: TnxQuery;
    nxtblContribuintes: TnxTable;
    dsContribuintes: TDataSource;
    nxtblContribuicoes: TnxTable;
    dsContribuicoes: TDataSource;
    nxtblContribuintesID_CONTRIB: TSmallintField;
    nxtblContribuintesID_REGIONAL: TSmallintField;
    nxtblContribuintesCPF: TFloatField;
    nxtblContribuintesNOME: TWideStringField;
    nxtblContribuintesEMAIL: TWideStringField;
    nxtblContribuintesTELEFONE: TWideStringField;
    nxtblContribuintesID_TIPO_PAG: TSmallintField;
    nxtblContribuintesOBS: TWideStringField;
    nxtblContribuintesTAG: TnxStringField;
    nxtblRegionais: TnxTable;
    dslRegionais: TDataSource;
    nxtblRegionaisID_REGIONAL: TSmallintField;
    nxtblRegionaisREGIONAL: TnxStringField;
    nxtblTiposPag: TnxTable;
    dsTiposPag: TDataSource;
    nxtblTiposPagID_TIPO_PAG: TSmallintField;
    nxtblTiposPagTIPO_PAG: TWideStringField;
    nxtblContribuintesID_STATUS: TSmallintField;
    nxtblContribuintesDT_CANCEL: TDateField;
    nxtblContribuintesDT_ULT_CONTRIB: TDateField;
    nxtblTiposStatus: TnxTable;
    dsTiposStatus: TDataSource;
    nxtblTiposStatusID_STATUS: TUnsignedAutoIncField;
    nxtblTiposStatusSTATUS: TnxStringField;
    nxtblContribuintesREGIONAL: TWideStringField;
    nxtblContribuintesTIPO_PAG: TnxStringField;
    nxtblContribuintesSTATUS: TnxStringField;
    nxtblContribuicoesID_REC: TUnsignedAutoIncField;
    nxtblContribuicoesID_CONTRIB: TSmallintField;
    nxtblContribuicoesMES_ANO: TDateTimeField;
    nxtblContribuicoesVALOR: TFloatField;
    nxtblContribuintesRESULTADO: TWideStringField;
    nxtblContribuintesMARK: TnxStringField;
    fldContribuintesIND_RECEBIDO: TBooleanField;
    fldContribuintesIND_LIDO: TBooleanField;
    fldContribuintesIND_RESPONDIDO: TBooleanField;
    strngfldContribuintesRESPOSTA: TWideStringField;
    strngfldContribuintesENCAMINHAMENTO: TWideStringField;
    fldContribuintesIND_PAGO: TBooleanField;
    fldContribuintesVALOR_CONTRIB: TFloatField;
    strngfldContribuintesNOME_SEM_ACENTO: TWideStringField;
    cdsContribuintes: TClientDataSet;
    dspContribuintes: TDataSetProvider;
    nxtblContribuintesREC_ID: TUnsignedAutoIncField;
    nxtblHistoricoContato: TnxTable;
    nxtblHistoricoContatoID_CONTRIB: TSmallintField;
    nxtblHistoricoContatoDT_CONTATO: TDateTimeField;
    nxtblHistoricoContatoTIPO: TnxStringField;
    strngfldHistoricoContatoDESCRICAO: TWideStringField;
    dsHistoricoContato: TDataSource;
    fldContribuintesMES_0: TFloatField;
    fldContribuintesMES_1: TFloatField;
    fldContribuintesMES_2: TFloatField;
    fldContribuintesMES_3: TFloatField;
    fldContribuintesMES_4: TFloatField;
    fldContribuintesMES_5: TFloatField;
    fldContribuintesMES_6: TFloatField;
    fldContribuintesMES_7: TFloatField;
    fldContribuintesMES_8: TFloatField;
    fldContribuintesMES_9: TFloatField;
    fldContribuintesMES_10: TFloatField;
    fldContribuintesMES_11: TFloatField;
    procedure DataModuleCreate(Sender: TObject);
    procedure cdsContatosWhatsAppSetText(Sender: TField; const Text: string);
    procedure cdsContatosWhatsAppGetText(Sender: TField; var Text: string; DisplayText: Boolean);
    procedure cdsContatosFone_ramalGetText(Sender: TField; var Text: string; DisplayText: Boolean);
    procedure nxtblContribuintesBeforePost(DataSet: TDataSet);
    procedure nxtblContribuintesAfterInsert(DataSet: TDataSet);
    procedure FieldOnGetText(Sender: TField; var Text: string; DisplayText: Boolean);
    procedure nxtblContribuintesCPFChange(Sender: TField);
    procedure nxtblContribuintesTELEFONEChange(Sender: TField);
    procedure nxtblContribuintesNOMEChange(Sender: TField);
    procedure DataModuleDestroy(Sender: TObject);
  private
    { Private declarations }
    FCritica: boolean;
    CursorContribuintes: TClientDataSet;

    function Locate(tab: TnxTable; nomeIdx: string; idx: integer; nomeResult: string): string;
  public
    { Public declarations }
    TextoWhats: string;
    procedure ExecTransacao(pProc: TProc);
    procedure GravaHistorico(const pTipo, pDescricao: string);
    procedure ZerarTags;
    function SetaIndice(Nome: string): boolean; // Result -> se é descending
    function MaxIdPessoa: integer;
    function PesqPorNomeSemAcento(pNome:string): integer;
    procedure AtualizaContribuicao(pIdContrib: integer; pMesAnoPagto: TDateTime; pValor: double);
    property Critica: boolean read FCritica write FCritica;
  end;


var
  DM: TDM;

implementation

uses
  UExtrato, UTelefone, UTable, funcoes;

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

{
TIPOS_STATUS
  0 --indef--
  1 Em dia
  2 Cancelado
  3 Suspenso
  4 Atrasado
  5 Falecido

ID_TIPO_PAG             NÃIO ESTÁ CORRESTPONDENDO A TIPO_PAG
  0 indeterminado
  1 EJUS
  2 DEPÓSITO/EM MÃOS
  3 BB
  4 CEF
  5 PIX
  6 CARTÃO DE CRÉDITO
  7 BANRISUL
}



procedure TDM.DataModuleCreate(Sender: TObject);
begin
  FormatSettings.ShortDateFormat :='dd/mm/yyyy';
  nxDatabase.AliasPath := GetCurrentDir + '\Database';
  nxSession.Active := True;
  nxServer.Active := True;
  nxDatabase.Active := True;
  nxTransactionContext.Active := True;
  nxtblContribuintes.Filtered := True;
  nxtblContribuintes.Open;
  cdsContribuintes.Open;
  nxtblContribuicoes.Open;
  nxtblRegionais.Open;
  nxtblTiposPag.Open;
  nxtblTiposStatus.Open;
  nxtblHistoricoContato.Open;

  CursorContribuintes := TClientDataSet.Create(nil);
  CursorContribuintes.CloneCursor(cdsContribuintes, False, False);
  ZerarTags;
  nxtblContribuintes.IndexFieldNames := 'regional;nome';
  Critica := True;
end;



procedure TDM.ExecTransacao(pProc: TProc);
var
  MinhaTransacao: Boolean;
begin
  // se já há transação aberta (ex: frmComunicacao), apenas participa
  MinhaTransacao := not NxDatabase.InTransaction;
  if MinhaTransacao then
    NxDatabase.StartTransaction;
  try
    pProc();
    if MinhaTransacao then
      NxDatabase.Commit;
  except
    if MinhaTransacao then
      NxDatabase.Rollback;
    raise;
  end;
end;

// Deve ser chamada DENTRO de uma transação existente (ExecTransacao ou frmComunicacao)
procedure TDM.GravaHistorico(const pTipo, pDescricao: string);
var
  IdContrib: Integer;
  Resumo: string;
begin
  IdContrib := nxtblContribuintes.FieldByName('ID_CONTRIB').AsInteger;
  Resumo    := FormatDateTime('dd/mm HH:nn', Now) + ' ' + pDescricao;

  nxtblContribuintes.Edit;
  nxtblContribuintes.FieldByName('RESULTADO').AsString := Resumo;
  nxtblContribuintes.Post;

  nxtblHistoricoContato.Insert;
  nxtblHistoricoContato.FieldByName('ID_CONTRIB').AsInteger  := IdContrib;
  nxtblHistoricoContato.FieldByName('DT_CONTATO').AsDateTime := Now;
  nxtblHistoricoContato.FieldByName('TIPO').AsString         := pTipo;
  nxtblHistoricoContato.FieldByName('DESCRICAO').AsString    := pDescricao;
  nxtblHistoricoContato.Post;
end;


procedure TDM.AtualizaContribuicao(pIdContrib: integer; pMesAnoPagto: TDateTime;   pValor: double);
begin
  if pValor <> 0.0 then
    with DM.nxtblContribuicoes do
    begin
      if Locate('ID_CONTRIB;MES_ANO', VarArrayof([pIdContrib, pMesAnoPagto]), []) then
      begin
        Edit;
        FieldByName('VALOR').AsFloat := pValor ;
      end
      else
      begin
        Insert;
        FieldByName('ID_CONTRIB').AsInteger := pIdContrib;
        FieldByName('MES_ANO').AsDateTime := StartOfTheMonth(pMesAnoPagto);
        FieldByName('VALOR').AsFloat := pValor;
      end;

      Post;
    end;
end;

procedure TDM.cdsContatosFone_ramalGetText(Sender: TField; var Text: string; DisplayText: Boolean);
begin
  try
    Text := TTelefone.GetFormato2(Sender.AsString, '51');
  except
    Text := Sender.AsString;
  end;
end;

procedure TDM.cdsContatosWhatsAppGetText(Sender: TField; var Text: string; DisplayText: Boolean);
begin
{
    try
      FoneWhats := TTelefone.Create(Sender.AsString);
      Text := FoneWhats.GetFormato4;
      FreeAndNil(FoneWhats);
    except
      Text := Sender.AsString;
      FreeAndNil(FoneWhats);
    end;
}
end;

procedure TDM.cdsContatosWhatsAppSetText(Sender: TField; const Text: string);
var
  FoneWhats: TTelefone;
begin
  try
    FoneWhats := TTelefone.Create(Text);
    Sender.AsString := FoneWhats.GetFormato4;
    FreeAndNil(FoneWhats);
  except
    Sender.AsString := Text;
    FreeAndNil(FoneWhats);
  end;
end;





function TDM.SetaIndice(Nome: string): boolean; // Result -> se é descending
begin
  nxtblContribuintes.IndexName := Nome;
  nxtblContribuintes.First;
end;


function TDM.Locate(tab: TnxTable; nomeIdx: string; idx: integer; nomeResult: string): string;
begin
  if tab.Locate(nomeIdx, idx, []) then
    result := tab.FieldByName(nomeResult).AsString
  else
    result := '---';
end;

function TDM.MaxIdPessoa: integer;
var
  Max: variant;
begin
  nxQuery.Open;
  Max := nxQuery['MaxIdPessoa'];
  if Max = Null then
    Result := 1
  else
    Result := Max;
end;

procedure TDM.ZerarTags;
begin
  DM.nxtblContribuintes.First;

  while not DM.nxtblContribuintes.Eof do
  begin
    try
      DM.nxtblContribuintes.Edit;
      DM.nxtblContribuintes.FieldByName('TAG').AsString := '';
      DM.nxtblContribuintes.Post;
    except
    end;

    DM.nxtblContribuintes.Next;
  end;

  DM.nxtblContribuintes.First;
end;


procedure TDM.nxtblContribuintesAfterInsert(DataSet: TDataSet);
begin
  nxtblContribuintes['ID_CONTRIB'] := MaxIdPessoa + 1;
end;

procedure TDM.nxtblContribuintesBeforePost(DataSet: TDataSet);
begin
  nxtblContribuintes['REGIONAL'] := Locate(nxtblRegionais,  'ID_REGIONAL', nxtblContribuintes.FieldByName('ID_REGIONAL').AsInteger, 'REGIONAL');
  nxtblContribuintes['TIPO_PAG'] := Locate(nxtblTiposPag,   'ID_TIPO_PAG', nxtblContribuintes.FieldByName('ID_TIPO_PAG').AsInteger, 'TIPO_PAG');
  nxtblContribuintes['STATUS']   := Locate(nxtblTiposStatus,'ID_STATUS',   nxtblContribuintes.FieldByName('ID_STATUS').AsInteger,   'STATUS');
end;


procedure TDM.nxtblContribuintesCPFChange(Sender: TField);
var
  NovoValor: string;
begin
  NovoValor := SoNumeros(Sender.AsString);
  if Sender.AsString <> NovoValor then
    try
      Sender.AsString := NovoValor;
    except
      // Silencia qualquer exceção, se ocorrer
    end;
end;

procedure TDM.nxtblContribuintesNOMEChange(Sender: TField);
begin
  nxtblContribuintes.FieldByName('NOME_SEM_ACENTO').AsString := AnsiUpperCase(SemAcentos(Sender.AsString));
end;

procedure TDM.nxtblContribuintesTELEFONEChange(Sender: TField);
var
  NovoValor: string;
begin
  try
    NovoValor := TTelefone.GetFormato2(Sender.AsString, '');
  except
    NovoValor := Sender.AsString;
  end;

  if Sender.AsString <> NovoValor then
    Sender.AsString := NovoValor;
end;

function TDM.PesqPorNomeSemAcento(pNome: string): integer;
begin
  Result := -1;

  CursorContribuintes.IndexFieldNames := 'NOME';
  CursorContribuintes.Filtered := False;

  CursorContribuintes.First;
  while not CursorContribuintes.EOf do
  begin
    if CursorContribuintes.FieldByName('NOME_SEM_ACENTO').AsString = AnsiUpperCase(SemAcentos(pNome)) then
    begin
      Result := CursorContribuintes.FieldByName('ID_CONTRIB').AsInteger;
      Exit;
    end;

    CursorContribuintes.Next;
  end;


{
    if CursorContribuintes.Locate('NOME_SEM_ACENTO', AnsiUpperCase(SemAcentos(pNome)), []) then
      Result := CursorContribuintes.FieldByName('ID_CONTRIB').AsInteger
    else
      Result := -1;
}
end;

procedure TDM.FieldOnGetText(Sender: TField; var Text: string; DisplayText: Boolean);
begin
  if Sender.AsFloat = 0.0 then
    Text := '-'
  else
    Text := FormatFloat('###,##0.00', Sender.AsFloat);
end;


procedure TDM.DataModuleDestroy(Sender: TObject);
begin
  CursorContribuintes.Free;
end;

end.
