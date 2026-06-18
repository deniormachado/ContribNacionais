unit UfrmEdit;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.DBCtrls, Data.DB, Datasnap.DBClient, System.StrUtils,
  Vcl.Mask, Vcl.ExtCtrls, Vcl.ComCtrls, UFrameDBdate, Vcl.Grids, Vcl.DBGrids,
  Vcl.Menus, Vcl.Themes;

type
  // Hint personalizado em estilo balão, com quebras de linha
  TMeuHintWindow = class(THintWindow)
  private
    procedure DrawBalloon(Canvas: TCanvas; const Rect: TRect; const Text: string);
  protected
    procedure Paint; override;
  public
    function CalcHintRect(MaxWidth: Integer; const AHint: string; AData: TCustomData): TRect; override;
  end;

  TfrmEdit = class(TForm)
    statusBar: TStatusBar;
    pnlEdit: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    DBEdit1: TDBEdit;
    DBEdit3: TDBEdit;
    DBEdit4: TDBEdit;
    DBEdit5: TDBEdit;
    DBEdit6: TDBEdit;
    DBMemo1: TDBMemo;
    cmbRegional: TComboBox;
    cmbTipoPag: TComboBox;
    DBEdit2: TDBEdit;
    cmbStatus: TComboBox;
    ds1: TDataSource;
    Panel2: TPanel;
    btnFechar: TButton;
    btnCancelar: TButton;
    btnEditar: TButton;
    Panel3: TPanel;
    Label11: TLabel;
    dbgrdHistorico: TDBGrid;
    dbgrdPagamentos: TDBGrid;
    lbl: TLabel;
    dbedtVALOR_CONTRIB: TDBEdit;

    procedure btnFecharClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure DBEdit3Exit(Sender: TObject);
    procedure DBEdit3Change(Sender: TObject);
    procedure btnEditarClick(Sender: TObject);
  private
    PagamentosFeitos: Boolean;
    FModoEdicao: Boolean;
    FOriginalHintWindowClass: THintWindowClass;
    procedure LoadCombos;
    procedure ConfigurarModo;
    procedure AtivarEdicao;
  public
    function InsereContrib(pNome, pRegional, pTipoPag: string): Boolean;
    function EditarVerPagtos: Boolean;
    procedure Abrir(ModoEdicao: Boolean);
  end;

var
  frmEdit: TfrmEdit;

implementation

uses
  UDM, funcoes, UKeyCombo, UfrmPagar;

{$R *.dfm}

{ TMeuHintWindow }

function TMeuHintWindow.CalcHintRect(MaxWidth: Integer; const AHint: string; AData: TCustomData): TRect;
var
  R: TRect;
  Flags: Cardinal;
begin
  R := Rect(0, 0, MaxWidth, 0);
  Flags := DT_LEFT or DT_NOPREFIX or DT_WORDBREAK or DT_CALCRECT;
  DrawText(Canvas.Handle, PChar(AHint), Length(AHint), R, Flags);
  // Adiciona padding
  InflateRect(R, 8, 8);
  Result := R;
end;

procedure TMeuHintWindow.DrawBalloon(Canvas: TCanvas; const Rect: TRect; const Text: string);
var
  R: TRect;
begin
  Canvas.Brush.Color := $0000CCFF; // amarelo forte
  Canvas.Pen.Color := clMaroon;
  Canvas.Pen.Width := 2;
  // Retângulo arredondado (balão)
  Canvas.RoundRect(Rect.Left, Rect.Top, Rect.Right, Rect.Bottom, 12, 12);
  // Texto
  R := Rect;
  InflateRect(R, -6, -6);
  Canvas.Font := Screen.HintFont;
  Canvas.Font.Color := clMaroon;
  Canvas.Font.Style := [fsBold];
  DrawText(Canvas.Handle, PChar(Text), Length(Text), R, DT_LEFT or DT_NOPREFIX or DT_WORDBREAK);
end;

procedure TMeuHintWindow.Paint;
begin
  DrawBalloon(Canvas, ClientRect, Caption);
end;

{ TfrmEdit }

procedure TfrmEdit.FormShow(Sender: TObject);
begin
  StatusBar.SimpleText := '';
  LoadCombos;

  DM.nxtblContribuicoes.Filter    := 'ID_CONTRIB = ' + DM.nxtblContribuintes.FieldByName('ID_CONTRIB').AsString;
  DM.nxtblContribuicoes.Filtered  := True;
  DM.nxtblContribuicoes.IndexName := 'IND_CONTRIB';

  DM.nxtblHistoricoContato.Filter   := 'ID_CONTRIB = ' + DM.nxtblContribuintes.FieldByName('ID_CONTRIB').AsString;
  DM.nxtblHistoricoContato.Filtered := True;

  if not FModoEdicao then
    if DM.nxtblContribuintes.State in [dsEdit, dsInsert] then
      DM.nxtblContribuintes.Cancel;

  // Salva a classe de hint original e substitui pela nossa
  FOriginalHintWindowClass := HintWindowClass;
  HintWindowClass := TMeuHintWindow;

  ConfigurarModo;

  if FModoEdicao then
    DBEdit3.SetFocus;
end;

procedure TfrmEdit.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  // Restaura hint original
  HintWindowClass := FOriginalHintWindowClass;

  DM.nxtblHistoricoContato.Filtered := False;
  DM.nxtblHistoricoContato.Filter   := '';
end;

procedure TfrmEdit.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if FModoEdicao and (DM.nxtblContribuintes.State in [dsInsert, dsEdit]) then
  begin
    CanClose := False;
    raise Exception.Create('Conclua ou cancele a edição antes de fechar o formulário');
  end;
end;

// ---------------------------------------------------------------------------
// Botão SALVAR
// ---------------------------------------------------------------------------
procedure TfrmEdit.btnFecharClick(Sender: TObject);
begin
  if FModoEdicao then
  begin
    DM.nxtblContribuintes.FieldByName('ID_REGIONAL').AsInteger := cmbRegional.GetKey;
    if DM.nxtblContribuintes.FieldByName('ID_REGIONAL').AsInteger = -1 then
      raise Exception.Create('Informe a regional');

    DM.nxtblContribuintes.FieldByName('ID_TIPO_PAG').AsInteger := cmbTipoPag.GetKey;
    if DM.nxtblContribuintes.FieldByName('ID_TIPO_PAG').AsInteger = -1 then
      raise Exception.Create('Informe o tipo de pagamento');

    DM.nxtblContribuintes.FieldByName('ID_STATUS').AsInteger := cmbStatus.GetKey;
    if DM.nxtblContribuintes.FieldByName('ID_STATUS').AsInteger = -1 then
      raise Exception.Create('Informe o status');

    DM.ExecTransacao(procedure
    begin
      DM.nxtblContribuintes.Post;
    end);
  end;

  Close;
end;

// ---------------------------------------------------------------------------
// Botão CANCELAR
// ---------------------------------------------------------------------------
procedure TfrmEdit.btnCancelarClick(Sender: TObject);
begin
  // Só pergunta se estiver em modo edição e houver modificações
  if FModoEdicao and DM.nxtblContribuintes.Modified then
  begin
    if not MsgOk('Cancelar edição e fechar?') then
      Exit;
  end;

  DM.ExecTransacao(procedure
  begin
    DM.nxtblContribuintes.Cancel;
  end);

  Close;
end;

// ---------------------------------------------------------------------------
// Botão EDITAR
// ---------------------------------------------------------------------------
procedure TfrmEdit.btnEditarClick(Sender: TObject);
begin
  AtivarEdicao;
end;

// ---------------------------------------------------------------------------
// Configuração visual conforme modo
// ---------------------------------------------------------------------------
procedure TfrmEdit.ConfigurarModo;
var
  i: Integer;
begin
  ControlesReadOnly(pnlEdit, not FModoEdicao);

  if FModoEdicao then
  begin
    // Modo edição: remove hint de todos os controles
    pnlEdit.Hint     := '';
    pnlEdit.ShowHint := False;
    for i := 0 to pnlEdit.ControlCount - 1 do
    begin
      pnlEdit.Controls[i].Hint     := '';
      pnlEdit.Controls[i].ShowHint := False;
    end;

    btnFechar.Caption   := 'Salvar';
    btnFechar.Visible   := True;
    btnCancelar.Caption := 'Cancelar';
    btnCancelar.Visible := True;
    btnEditar.Visible   := False;
  end
  else
  begin
    // Modo consulta: todos os campos exibem o mesmo hint (com quebra de linha)
    const cHint = 'Clique em "Editar" para modificar os dados'#13#10'ou utilize o menu de contexto para mais opções';
    pnlEdit.Hint     := cHint;
    pnlEdit.ShowHint := True;
    for i := 0 to pnlEdit.ControlCount - 1 do
    begin
      pnlEdit.Controls[i].Hint     := cHint;
      pnlEdit.Controls[i].ShowHint := True;
    end;

    btnFechar.Caption   := 'Fechar';
    btnFechar.Visible   := True;
    btnCancelar.Visible := False;
    btnEditar.Visible   := True;
  end;
end;

procedure TfrmEdit.AtivarEdicao;
begin
  if not (DM.nxtblContribuintes.State in [dsEdit, dsInsert]) then
    DM.nxtblContribuintes.Edit;

  FModoEdicao := True;
  ConfigurarModo;
  DBEdit3.SetFocus;
end;

// ---------------------------------------------------------------------------
// Combos
// ---------------------------------------------------------------------------
procedure TfrmEdit.LoadCombos;
begin
  cmbRegional.Load(DM.nxtblRegionais, 'REGIONAL', 'ID_REGIONAL');
  cmbRegional.ItemIndex := -1;
  cmbRegional.SetKey(DM.nxtblContribuintes.FieldByName('ID_REGIONAL').AsInteger);

  cmbTipoPag.Load(DM.nxtblTiposPag, 'TIPO_PAG', 'ID_TIPO_PAG');
  cmbTipoPag.ItemIndex := -1;
  cmbTipoPag.SetKey(DM.nxtblContribuintes.FieldByName('ID_TIPO_PAG').AsInteger);

  cmbStatus.Load(DM.nxtblTiposStatus, 'STATUS', 'ID_STATUS');
  cmbStatus.ItemIndex := -1;
  cmbStatus.SetKey(DM.nxtblContribuintes.FieldByName('ID_STATUS').AsInteger);
end;

// ---------------------------------------------------------------------------
// DBEdit3 — máscara só números
// ---------------------------------------------------------------------------
procedure TfrmEdit.DBEdit3Exit(Sender: TObject);
begin
  try
    if DM.nxtblContribuintes.State in [dsEdit, dsInsert] then
      (Sender as TDBEdit).Field.AsString := SoNumeros((Sender as TDBEdit).Text);
  except
    // Silencia exceções
  end;
end;

procedure TfrmEdit.DBEdit3Change(Sender: TObject);
begin
  try
    if DM.nxtblContribuintes.State in [dsEdit, dsInsert] then
      (Sender as TDBEdit).Field.AsString := SoNumeros((Sender as TDBEdit).Text);
  except
    // Silencia exceções
  end;
end;

// ---------------------------------------------------------------------------
// Ponto de entrada público
// ---------------------------------------------------------------------------
procedure TfrmEdit.Abrir(ModoEdicao: Boolean);
begin
  FModoEdicao := ModoEdicao;
  ShowModal;
end;

function TfrmEdit.EditarVerPagtos: Boolean;
begin
  Abrir(True);
  Result := PagamentosFeitos;
end;

function TfrmEdit.InsereContrib(pNome, pRegional, pTipoPag: string): Boolean;
begin
  LoadCombos;
  DM.nxtblContribuintes.Insert;
  DM.nxtblContribuintes.FieldByName('NOME').AsString            := TitleCase(pNome);
  DM.nxtblContribuintes.FieldByName('REGIONAL').AsString        := pRegional;
  DM.nxtblContribuintes.FieldByName('TIPO_PAG').AsString        := pTipoPag;
  DM.nxtblContribuintes.FieldByName('ID_REGIONAL').AsInteger    := cmbRegional.FindAndMove(pRegional);
  DM.nxtblContribuintes.FieldByName('ID_TIPO_PAG').AsInteger    := cmbTipoPag.FindAndMove(pTipoPag);
  DM.nxtblContribuintes.FieldByName('ID_STATUS').AsInteger      := cmbStatus.FindAndMove('--indef--');
  DM.nxtblContribuintes.FieldByName('VALOR_CONTRIB').AsCurrency := 0;
  Abrir(True);
end;

end.