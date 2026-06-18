unit UfrmComunicacao;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.DBCtrls, Data.DB, Datasnap.DBClient, System.StrUtils,
  Vcl.Mask, Vcl.ExtCtrls, Vcl.ComCtrls, UFrameDBdate, Vcl.Grids, Vcl.DBGrids;

type
  TfrmComunicacao = class(TForm)
    statusBar: TStatusBar;
    Panel1: TPanel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label8: TLabel;
    DBEdit3: TDBEdit;
    DBEdit4: TDBEdit;
    DBMemo1: TDBMemo;
    ds1: TDataSource;
    Panel3: TPanel;
    Label11: TLabel;
    pnl1: TPanel;
    btnFechar: TButton;
    btnCancelar: TButton;
    lbl11: TLabel;
    dbmmoENCAMINHAMENTO: TDBMemo;
    dbchkRECEBIDO: TDBCheckBox;
    dbchkLIDO: TDBCheckBox;
    dbchkRESPONDIDO: TDBCheckBox;
    dbmmoRESPOSTA: TDBMemo;
    lbl1: TLabel;
    edtRegional: TEdit;
    dbchkIND_PAGO: TDBCheckBox;
    pnlHistorico: TPanel;
    dbgrdHistorico: TDBGrid;
    procedure btnFecharClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormActivate(Sender: TObject);
    procedure dbnvgrClick(Sender: TObject; Button: TNavigateBtn);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure dbedtNomeClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    dsHistorico:     TDataSource;   // datasource para nxtblHistoricoContato
    // Valores originais capturados no FormShow para detectar alteraÃ§Ãµes
    FOrigRecebido:   Boolean;
    FOrigLido:       Boolean;
    FOrigRespondido: Boolean;
    FOrigPago:       Boolean;
  public
    { Public declarations }
  end;

var
  frmComunicacao: TfrmComunicacao;

implementation

uses
  UDM, funcoes, UKeyCombo;

{$R *.dfm}

procedure TfrmComunicacao.btnCancelarClick(Sender: TObject);
begin
  if DM.nxtblContribuintes.Modified then
    if not MsgOk('Cancelar edição?') then
      Exit;

  DM.nxtblContribuintes.Cancel;
  DM.nxDatabase.Rollback;
  Close;
end;

procedure TfrmComunicacao.btnFecharClick(Sender: TObject);
var
  fResposta:       string;
  fEncaminhamento: string;
  fStatusDesc:     string;

  procedure InsereHistorico(const pTipo, pDescricao: string);
  begin
    DM.nxtblHistoricoContato.Insert;
    DM.nxtblHistoricoContato.FieldByName('ID_CONTRIB').AsInteger  := DM.nxtblContribuintes.FieldByName('ID_CONTRIB').AsInteger;
    DM.nxtblHistoricoContato.FieldByName('DT_CONTATO').AsDateTime := Now;
    DM.nxtblHistoricoContato.FieldByName('TIPO').AsString         := pTipo;
    DM.nxtblHistoricoContato.FieldByName('DESCRICAO').AsString    := pDescricao;
    DM.nxtblHistoricoContato.Post;
  end;

begin
  try
    // 1. Coleta valores ANTES do Post
    fResposta       := DM.nxtblContribuintes.FieldByName('RESPOSTA').AsString;
    fEncaminhamento := DM.nxtblContribuintes.FieldByName('ENCAMINHAMENTO').AsString;

    // Compara com valores originais capturados no FormShow (TField não tem .Modified)
    fStatusDesc := '';
    if DM.nxtblContribuintes.FieldByName('IND_RECEBIDO').AsBoolean   <> FOrigRecebido   then fStatusDesc := fStatusDesc + 'Recebido ';
    if DM.nxtblContribuintes.FieldByName('IND_LIDO').AsBoolean       <> FOrigLido       then fStatusDesc := fStatusDesc + 'Lido ';
    if DM.nxtblContribuintes.FieldByName('IND_RESPONDIDO').AsBoolean <> FOrigRespondido then fStatusDesc := fStatusDesc + 'Respondido ';
    if DM.nxtblContribuintes.FieldByName('IND_PAGO').AsBoolean       <> FOrigPago       then fStatusDesc := fStatusDesc + 'Pago ';

    // 2. Atualiza RESULTADO diretamente no Edit já aberto
    if Trim(fResposta) <> '' then
      DM.nxtblContribuintes.FieldByName('RESULTADO').AsString :=
        FormatDateTime('dd/mm HH:nn', Now) + ' ' + fResposta;

    // 3. Post único do contribuinte
    DM.nxtblContribuintes.Post;

    // 4. Insere histórico - apenas em nxtblHistoricoContato
    if Trim(fResposta) <> '' then
      InsereHistorico('RESPOSTA', fResposta);
    if Trim(fEncaminhamento) <> '' then
      InsereHistorico('ENCAMINHAMENTO', fEncaminhamento);
    if Trim(fStatusDesc) <> '' then
      InsereHistorico('STATUS', Trim(fStatusDesc));

    DM.nxDatabase.Commit;
  except
    on E: Exception do ShowMessage(E.Message);
  end;
  Close;
end;

procedure TfrmComunicacao.dbedtNomeClick(Sender: TObject);
begin
  if not (DM.nxtblContribuintes.State in [dsEdit, dsInsert]) then
  begin
    statusBar.SimpleText := 'Use o botão com a flecha para cima para editar';
    Beep;
  end;
end;

procedure TfrmComunicacao.dbnvgrClick(Sender: TObject; Button: TNavigateBtn);
begin
  case Button of
    nbCancel: StatusBar.SimpleText := 'Operação cancelada.';
    nbPost:   StatusBar.SimpleText := 'Operação concluída.';
  end;

  btnFechar.Enabled := not (DM.nxtblContribuintes.State in [dsEdit, dsInsert]);
end;

procedure TfrmComunicacao.FormActivate(Sender: TObject);
begin
  StatusBar.SimpleText := '';
end;

procedure TfrmComunicacao.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  // Limpa filtro do histórico
  DM.nxtblHistoricoContato.Filtered := False;
  DM.nxtblHistoricoContato.Filter   := '';
end;


procedure TfrmComunicacao.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if DM.nxtblContribuintes.State in [dsInsert, dsEdit] then
    raise Exception.Create('Conforme ou cancele antes de fechar o formulário');

  if DM.nxDatabase.InTransaction then
    raise Exception.Create('Form sendo fechado com Transação aberta');
end;

procedure TfrmComunicacao.FormShow(Sender: TObject);
begin
  if DM.nxDatabase.InTransaction then
    raise Exception.Create('Form sendo aberto com Transação aberta');

  DM.nxDatabase.StartTransaction();
  edtRegional.Text := DM.nxtblContribuintes.FieldByName('REGIONAL').AsString;

  // Filtra e conecta o histórico ao grid
  DM.nxtblHistoricoContato.Filter   := 'ID_CONTRIB = ' + DM.nxtblContribuintes.FieldByName('ID_CONTRIB').AsString;
  DM.nxtblHistoricoContato.Filtered := True;

  // Captura estado original dos checkboxes (TField nao tem .Modified)
  FOrigRecebido   := DM.nxtblContribuintes.FieldByName('IND_RECEBIDO').AsBoolean;
  FOrigLido       := DM.nxtblContribuintes.FieldByName('IND_LIDO').AsBoolean;
  FOrigRespondido := DM.nxtblContribuintes.FieldByName('IND_RESPONDIDO').AsBoolean;
  FOrigPago       := DM.nxtblContribuintes.FieldByName('IND_PAGO').AsBoolean;

  DBEdit3.SetFocus;
end;


end.
