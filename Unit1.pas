// {$DEFINE LOG_WHATS}
// {$DEFINE LOGDEBUG}
unit Unit1;

interface

uses
  Winapi.Windows, Winapi.Messages, Winapi.ShellAPI, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Vcl.StdCtrls, Vcl.Grids, Datasnap.DBClient, System.UITypes,
  Vcl.ComCtrls, Vcl.ExtCtrls, Vcl.DBCtrls, Vcl.Buttons,  Clipbrd, UExtrato, Math, System.DateUtils, StrUtils,
  DelphiZXingQRCode, ActiveX, ComObj, UIAutomationClient_TLB,
  Vcl.AppEvnts, Vcl.Menus, UframeSenha, Vcl.Imaging.pngimage, Vcl.DBGrids,
  System.Generics.Collections, System.Generics.Defaults,
  uOpenOffice, uOpenOfficeHelper, uOpenOffice_calc,
  UctrlWhatsApp;   // Nova unit com a classe TWhatsAppControl

type
  TImportStats = record
    Ignorados: Integer;
    Alterados: Integer;
    Incluidos: Integer;
    Erros: Integer;
    procedure Reset;
    function ToString: string;
  end;

  TColunasMap = record
    Nome, Regional, Tipo, CPF, Telefone, Email: Integer;
    function IsValid: Boolean;
    procedure Reset;
  end;

  TForm1 = class(TForm)
    dlgOpenImport: TOpenDialog;
    dlgSave: TSaveDialog;
    statusBar: TStatusBar;
    pnlLateral: TPanel;
    mmo1: TMemo;
    pnlPrincipal: TPanel;
    dbgrdSocios: TDBGrid;
    pnl3: TPanel;
    lbl1: TLabel;
    edtFiltro: TEdit;
    btnLimpa: TBitBtn;
    btnFiltrar: TButton;
    dbnvgr: TDBNavigator;
    pnlSplitter: TPanel;
    tmrSalva: TTimer;
    pgcBotoes: TPageControl;
    tsContatos: TTabSheet;
    tsManutencao: TTabSheet;
    pnl1: TPanel;
    btnListaAtualAtivos: TButton;
    tsRelatorios: TTabSheet;
    pnl4: TPanel;
    pnl6: TPanel;
    btnExportar: TButton;
    popMmo1: TPopupMenu;
    dlgOpenVCF: TOpenDialog;
    mniLimpar: TMenuItem;
    mniCopiar: TMenuItem;
    mniSalvarcomo: TMenuItem;
    cmbViews: TComboBox;
    pnlFiltros: TPanel;
    chkMostrarTodos: TCheckBox;
    btnListaWhats2: TButton;
    edtPesqNome: TEdit;
    frameSenhaDesbloqueio: TframeSenha;
    btnEmpty: TButton;
    popGrid: TPopupMenu;
    mniDeletar: TMenuItem;
    mniAlterar: TMenuItem;
    mniIncluir: TMenuItem;
    chkComCPF: TCheckBox;
    btnTotais: TButton;
    btnSalvaView: TButton;
    mniHashtags: TMenuItem;
    mniPARTE1: TMenuItem;
    mniPARTE2: TMenuItem;
    mniPARTE3: TMenuItem;
    btnTelefXwhats: TButton;
    mniMarcar: TMenuItem;
    mniDesmarcar: TMenuItem;
    chkMarcados: TCheckBox;
    mniDesmarcarTodos: TMenuItem;
    mniN2: TMenuItem;
    img: TImage;
    mniEnviarWhats: TMenuItem;
    ApplicationEvents1: TApplicationEvents;
    btnColunas: TButton;
    pnlTop: TPanel;
    btnImportExcel: TButton;
    Button2: TButton;
    btnCarregarValoresPg: TButton;
    chkPgPIX: TCheckBox;
    Button8: TButton;
    mniWhatsDenior: TMenuItem;
    chkSite: TCheckBox;
    btnLimpaResultados: TButton;
    chkAtrasados: TCheckBox;
    btnEnviarWhats: TButton;
    N1: TMenuItem;
    N2: TMenuItem;
    Whatsptodosmostrados1: TMenuItem;
    chkPOA: TCheckBox;
    mniN3: TMenuItem;
    mniPagar1: TMenuItem;
    dbgrd1: TDBGrid;
    mniLimparResultado: TMenuItem;
    chkMsgNaoEnviada: TCheckBox;
    procedure btnFiltrarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnEditPostClick(Sender: TObject);
    procedure dbgrdSociosTitleClick(Column: TColumn);
    procedure dbnvgrClick(Sender: TObject; Button: TNavigateBtn);
    procedure btnLimpaClick(Sender: TObject);
    procedure dbgrdSociosDblClick(Sender: TObject);
    procedure pnlSplitterClick(Sender: TObject);
    procedure mniLimparClick(Sender: TObject);
    procedure mniCopiarClick(Sender: TObject);
    procedure mniSalvarcomoClick(Sender: TObject);
    procedure cmbViewsChange(Sender: TObject);
    procedure chkMostrarTodosClick(Sender: TObject);
    procedure edtPesqNomeEnter(Sender: TObject);
    procedure edtPesqNomeKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure pgcBotoesChange(Sender: TObject);
    procedure frameSenhaDesbloqueioedtSenhaChange(Sender: TObject);
    procedure btnEmptyClick(Sender: TObject);
    procedure mniDeletarClick(Sender: TObject);
    procedure mniAlterarClick(Sender: TObject);
    procedure mniIncluirClick(Sender: TObject);
    procedure dbgrdSociosDrawColumnCell(Sender: TObject; const Rect: TRect; DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure btnTotaisClick(Sender: TObject);
    procedure btnSalvaViewClick(Sender: TObject);
    procedure btnTelefXwhatsClick(Sender: TObject);
    procedure btnEnviarWhatsClick(Sender: TObject);
    procedure mniPARTE1Click(Sender: TObject);
    procedure mniMarcarClick(Sender: TObject);
    procedure mniDesmarcarClick(Sender: TObject);
    procedure mniDesmarcarTodosClick(Sender: TObject);
    procedure pnlSplitterResize(Sender: TObject);
    procedure mniEnviarWhatsClick(Sender: TObject);
    procedure ApplicationEvents1Message(var Msg: tagMSG; var Handled: Boolean);
    procedure btnColunasClick(Sender: TObject);
    procedure dbgrdSociosMouseWheelDown(Sender: TObject; Shift: TShiftState;
      MousePos: TPoint; var Handled: Boolean);
    procedure dbgrdSociosMouseWheelUp(Sender: TObject; Shift: TShiftState;
      MousePos: TPoint; var Handled: Boolean);
    procedure Button2Click(Sender: TObject);
    procedure btnCarregarValoresPgClick(Sender: TObject);
    procedure Button8Click(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure mniWhatsDeniorClick(Sender: TObject);
    procedure btnLimpaResultadosClick(Sender: TObject);
    procedure mniPagar1Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnImportExcelClick(Sender: TObject);
    procedure mniLimparResultadoClick(Sender: TObject);
  private

    FWhatsApp: TWhatsAppControl;  // Instância da classe de automação
    procedure GerarQRcode(pValor: Currency);
    function GerarCodCopiaCola(const pChavePix: string; pValor: Currency): string;
    function ValorContrib(pUpdate: boolean = False): Currency;
    function SubstituirTokens(pTemplate: string; pNome: string; pValor: double): string;
    procedure Msg(str: String; n: integer);
    procedure MsgListados;
    procedure ColunaVisivel(Campo: string);
    procedure UmaMsgWhats(pNome, pTelefone: string; pValorContrib: Currency);
    procedure WM_MOVE(var Message: TWMMove); message WM_MOVE;
    procedure AtualizaPagamentosGrid;
    procedure AtualizarTitulosMeses;
    procedure EnviarMsgWhats(pNumeroWhats, pMensagem: string; pValor: Currency);
    function WhatsApp: TWhatsAppControl;
    // Métodos auxiliares para Pix (mantidos)
    function FormatarValorPix(pValorNum: Currency): string;
    procedure Log(pMsg: string);
    procedure LogDebug(pMsg: string);
    procedure FazerPesquisa(const TermoPesquisa: string);
    procedure LimparCampoPesquisa;

  public
    function GetFiltro: string;
    procedure SetFiltro;
  end;

var
  Form1: TForm1;

const
  PAGE_ROLL = 40;
  CHAVE_PIX = '73282907000164';
  ZERO_WIDTH_SPACE = #$200B;

implementation

{$R *.dfm}

uses
  UDM, UfrmFind, UfrmEdit, UTelefone, UfrmTotais, UCdsSaveCSV, UTable,
  UfrmColunas, Urecord, UComparaStr, UGlobal,
  Excel4Delphi, Excel4Delphi.Stream,
  UfrmResultadoEnvio, UfrmTxtWhats, UfrmComunicacao, UMesesValores, pmw_TLB,
  funcoes, UfrmConfirmaContato;

// ============================================================================
// Implementação de TColunasMap e TImportStats (mantidos iguais)
// ============================================================================

function TColunasMap.IsValid: Boolean;
begin
  Result := Nome >= 0;
end;

procedure TColunasMap.Reset;
begin
  Nome := -1;
  Regional := -1;
  Tipo := -1;
  CPF := -1;
  Telefone := -1;
  Email := -1;
end;

procedure TImportStats.Reset;
begin
  Incluidos := 0;
  Alterados := 0;
  Ignorados := 0;
  Erros := 0;
end;

function TImportStats.ToString: string;
begin
  Result := Format('✓ Incluídos: %d' + sLineBreak +
                   '✓ Alterados: %d' + sLineBreak +
                   '⊘ Ignorados: %d' + sLineBreak +
                   '✗ Erros: %d', [Incluidos, Alterados, Ignorados, Erros]);
end;



function MesmoMesAno(const D1, D2: TDateTime): Boolean;
begin
  Result := (YearOf(D1) = YearOf(D2)) and (MonthOf(D1) = MonthOf(D2));
end;

// ---------------------------------------------------------------------------
// EXCEL/PLANILHA HELPERS
// ---------------------------------------------------------------------------

function LerCelulaSegura(Sheet: TZSheet; Col, Row: Integer): string;
begin
  Result := '';
  try
    if (Col >= 0) and (Row >= 0) then
      Result := Trim(Sheet.Cell[Col, Row].AsString);
  except
    Result := '';
  end;
end;

function LerCelulaNumero(Sheet: TZSheet; Col, Row: Integer): Currency;
begin
  Result := 0;
  try
    if (Col >= 0) and (Row >= 0) then
      Result := Sheet.Cell[Col, Row].AsDouble;
  except
    Result := 0;
  end;
end;

function ColunaContem(const Cabecalho: string; const Palavras: array of string): Boolean;
var
  CabecalhoUpper: string;
  Palavra: string;
begin
  Result := False;
  CabecalhoUpper := AnsiUpperCase(Cabecalho);
  for Palavra in Palavras do
    if Pos(AnsiUpperCase(Palavra), CabecalhoUpper) > 0 then
      Exit(True);
end;

function MsgProgresso(const Atual, Total: Integer): string;
begin
  Result := Format('Processando... %d%% (%d/%d)', [(Atual * 100) div Total, Atual, Total]);
end;

function MsgErro(const Linha: Integer; const Erro, Contexto: string): string;
begin
  Result := Format('ERRO Linha %d: %s | %s', [Linha, Erro, Contexto]);
end;

// ============================================================================
// Implementação dos métodos do formulário
// ============================================================================

procedure TForm1.ApplicationEvents1Message(var Msg: tagMSG; var Handled: Boolean);
var
  i: SmallInt;
begin
  if Msg.message = WM_MOUSEWHEEL then
  begin
    Msg.message := WM_VSCROLL;
    Msg.lParam := 0;
    i := HiWord(Msg.wParam);
    if i > 0 then
      Msg.wParam := SB_LINEUP
    else
      Msg.wParam := SB_LINEDOWN;
    Handled := False;
  end;
end;

procedure TForm1.Log(pMsg: string);
begin
  mmo1.Lines.Add(pMsg);
end;

procedure TForm1.LogDebug(pMsg: string);
begin
  {$IFDEF LOGDEBUG}
  mmo1.Lines.Add('[DBG] ' + pMsg);
  {$ENDIF}
end;

function TForm1.SubstituirTokens(pTemplate: string; pNome: string; pValor: double): string;
var
  ValorFormatado: string;
  function ExtraiNomeCurto(const NomeCompleto: string): string;
  var
    Termos: TArray<string>;
    Termo: string;
    Resultado: string;
    i: Integer;
  begin
    Termos := NomeCompleto.Split([' '], TStringSplitOptions.ExcludeEmpty);
    Resultado := '';
    if Length(Termos) = 0 then Exit('');
    Resultado := Termos[0];
    if Length(Resultado) >= 4 then Exit(Resultado);
    for i := 1 to High(Termos) do
    begin
      Termo := Termos[i];
      if Length(Termo) <= 3 then
        Resultado := Resultado + ' ' + Termo
      else
      begin
        Resultado := Resultado + ' ' + Termo;
        Break;
      end;
    end;
    Result := Resultado;
  end;
begin
  ValorFormatado := Format('%.2n', [pValor]);
  Result := pTemplate;
  Result := StringReplace(Result, '%primnome' , ExtraiNomeCurto(pNome), [rfReplaceAll, rfIgnoreCase]);
  Result := StringReplace(Result, '%nome'     , pNome, [rfReplaceAll, rfIgnoreCase]);
  Result := StringReplace(Result, '%valor'    , ValorFormatado, [rfReplaceAll, rfIgnoreCase]);
  Result := StringReplace(Result, '_'         , ZERO_WIDTH_SPACE, [rfReplaceAll, rfIgnoreCase]);
end;

procedure TForm1.btnEditPostClick(Sender: TObject);
begin
  with DM.nxtblContribuintes do
  try
    DisableControls;
    Filtered := False;
    First;
    try
      while not EOF do
      begin
        DM.ExecTransacao(
          procedure
          begin
            Edit;
            Post;
          end);

        Next;
        Msg(IntToStr(Recno), 0);
      end;

    except
      on E:Exception do
        AddToMemo(mmo1, 'Erro em:' + FieldByName('nome').AsString);
    end;

  finally
    First;
    Filtered := True;
    EnableControls;
  end;
end;

procedure TForm1.btnEmptyClick(Sender: TObject);
begin
  if not MsgOk('Confirma exclusão de todos contatos?', 'CUIDADO !!!!') then
    Exit;
  DM.nxtblContribuintes.EmptyTable;
end;

procedure TForm1.btnLimpaClick(Sender: TObject);
begin
  edtFiltro.Clear;
  btnFiltrarClick(nil);
end;

procedure TForm1.btnSalvaViewClick(Sender: TObject);
begin
  if not dlgSave.Execute then Exit;
  try
    DM.nxtblContribuintes.DisableControls;
    SaveView(dbgrdSocios, dlgSave.FileName);
  finally
    DM.nxtblContribuintes.EnableControls;
  end;

  ShowMessage('Concluído. Arquivo salvo em '#13#10 + dlgSave.FileName);
end;

procedure TForm1.btnTelefXwhatsClick(Sender: TObject);
begin
  DM.nxtblContribuintes.First;
  while not DM.nxtblContribuintes.Eof do
  begin
    try
      DM.nxtblContribuintes.Edit;
      DM.nxtblContribuintes.FieldByName('telefone').AsString := DM.nxtblContribuintes.FieldByName('telefone').AsString;
      DM.nxtblContribuintes.Post;
    except
    end;

    DM.nxtblContribuintes.Next;
  end;
end;

procedure TForm1.btnTotaisClick(Sender: TObject);
begin
  frmTotais.ShowModal;
end;

procedure TForm1.btnFiltrarClick(Sender: TObject);
begin
  SetFiltro;
  DM.nxtblContribuintes.Filtered := True;
end;



// ============================================================================
// IMPORTAÇÃO EXCEL -
// ============================================================================
procedure TForm1.btnImportExcelClick(Sender: TObject);
const
  LINHA_CABECALHO = 1;        // segunda linha física (índice 1)
  LINHA_PRIMEIRO_DADO = 2;    // terceira linha física
var
  Workbook: TZWorkBook;
  LogErros: TStringList;
  Stats: TImportStats;
  MesesAlvo: array[0..11] of TDateTime;
  MesTemColuna: array[0..11] of Boolean;
  ColunasCad: TColunasMap;
  IdContrib: Integer;
  MesReferencia: TDateTime;
  Sheet: TZSheet;
  Linha, Col, i: Integer;
  Nome, Cabecalho: string;
  NomeSemAcento: string;
  JaExiste: Boolean;
  IndiceMes: Integer;
  ValorCelula: Currency;
  ValoresMes: array[0..11] of Currency;
  DataBase: TDateTime;

  // ---------- Funções locais ----------

  function ParseMesAno(const Cabecalho: string): Integer;
  const
    MESES_PT: array[1..12] of string = (
      'JAN', 'FEV', 'MAR', 'ABR', 'MAI', 'JUN',
      'JUL', 'AGO', 'SET', 'OUT', 'NOV', 'DEZ'
    );
    MESES_EN: array[1..12] of string = (
      'JAN', 'FEB', 'MAR', 'APR', 'MAY', 'JUN',
      'JUL', 'AUG', 'SEP', 'OCT', 'NOV', 'DEC'
    );
  var
    Cabec: string;
    i, Mes, Ano: Integer;
    AnoRef, MesRef, DiaRef: Word;
    DataMes: TDateTime;
  begin
    Result := -1;
    if Cabecalho.Trim.IsEmpty then Exit;
    Cabec := AnsiUpperCase(SemAcentos(Cabecalho));

    Ano := 0;
    for i := 2000 to 2100 do
      if Cabec.Contains(IntToStr(i)) then
      begin
        Ano := i;
        Break;
      end;

    Mes := 0;
    for i := 1 to 12 do
      if Cabec.Contains(MESES_PT[i]) then
      begin
        Mes := i;
        Break;
      end;
    if Mes = 0 then
      for i := 1 to 12 do
        if Cabec.Contains(MESES_EN[i]) then
        begin
          Mes := i;
          Break;
        end;
    if Mes = 0 then
      for i := 1 to 12 do
        if Cabec.Contains(Format('%.2d', [i])) then
        begin
          Mes := i;
          Break;
        end;
    if Mes = 0 then Exit;

    if Ano = 0 then
    begin
      DecodeDate(MesReferencia, AnoRef, MesRef, DiaRef);
      if Mes > MesRef then
        Ano := AnoRef - 1
      else
        Ano := AnoRef;
    end;

    DataMes := EncodeDate(Ano, Mes, 1);
    for i := 0 to 11 do
      if MesesAlvo[i] = DataMes then
        Exit(i);
    Result := -1;
  end;

  function MapearColunasCadastro(Sheet: TZSheet; out Colunas: TColunasMap): Boolean;
  begin
    Colunas.Reset;
    for var Col := 0 to Sheet.ColCount - 1 do
    begin
      var Cabecalho := LerCelulaSegura(Sheet, Col, LINHA_CABECALHO);
      if ColunaContem(Cabecalho, ['NOME']) then
        Colunas.Nome := Col
      else if ColunaContem(Cabecalho, ['REGIONAL', 'REGIAO', 'REGIÃO']) then
        Colunas.Regional := Col
      else if ColunaContem(Cabecalho, ['TIPO']) then
        Colunas.Tipo := Col
      else if ColunaContem(Cabecalho, ['CPF']) then
        Colunas.CPF := Col
      else if ColunaContem(Cabecalho, ['TEL', 'FONE', 'CELULAR', 'TELEFONE']) then
        Colunas.Telefone := Col
      else if ColunaContem(Cabecalho, ['EMAIL', 'E-MAIL', 'MAIL']) then
        Colunas.Email := Col;
    end;
    Result := Colunas.Nome >= 0;
  end;

  procedure DeletarContribuicoesDoMes(const IdContrib: Integer; const Mes: TDateTime);
  begin
    if DM.nxtblContribuicoes.Locate('ID_CONTRIB;MES_ANO',
       VarArrayOf([IdContrib, Mes]), []) then
      DM.nxtblContribuicoes.Delete;
  end;

  procedure InserirContribuicao(const IdContrib: Integer; const Mes: TDateTime; const Valor: Currency);
  begin
    if Valor > 0 then
    begin
      DM.nxtblContribuicoes.Insert;
      DM.nxtblContribuicoes.FieldByName('ID_CONTRIB').AsInteger := IdContrib;
      DM.nxtblContribuicoes.FieldByName('MES_ANO').AsDateTime   := Mes;
      DM.nxtblContribuicoes.FieldByName('VALOR').AsFloat        := Valor;
      DM.nxtblContribuicoes.Post;
    end;
  end;

  function ProcessarTelefone(const TelefoneInput: string): string;
  begin
    Result := '';
    if TelefoneInput.Trim.IsEmpty then Exit;
    try
      var Tel := TTelefone.Create(TelefoneInput);
      try
        Result := Tel.Get9digitos;
      finally
        Tel.Free;
      end;
    except
      Result := SoNumeros(TelefoneInput);
    end;
  end;

  procedure UpdateField(const NomeCampo: string; const Valor: string);
  begin
    if Trim(Valor).IsEmpty then Exit;
    DM.nxtblContribuintes.FieldByName(NomeCampo).AsString := Valor;
  end;

// ---------- Início do código principal ----------
begin
  if not dlgOpenImport.Execute then Exit;

  if MessageDlg(
    'ATENÇÃO: Esta importação irá SUBSTITUIR os valores dos meses que possuem colunas na planilha.' + sLineBreak +
    'Meses sem coluna permanecerão inalterados.' + sLineBreak +
    sLineBreak +
    'Deseja continuar?',
    mtWarning, [mbYes, mbNo], 0) <> mrYes then Exit;

  FormatSettings.ShortDateFormat := 'dd/mm/yyyy';
  Stats.Reset;
  MesReferencia := StartOfTheMonth(Now);

  DataBase := IncMonth(StartOfTheMonth(Now), -12);
  for i := 0 to 11 do
    MesesAlvo[i] := IncMonth(DataBase, i);

  Workbook := TZWorkBook.Create(Self);
  LogErros := TStringList.Create;
  try
    mmo1.Lines.Clear;
    Log('=== IMPORTAÇÃO INICIADA (atualização apenas dos meses presentes) ===');
    Log(Format('Arquivo: %s', [ExtractFileName(dlgOpenImport.FileName)]));
    Log('Período alvo:');
    Log('');

    Workbook.LoadFromFile(dlgOpenImport.FileName);
    if Workbook.Sheets.Count = 0 then
      raise Exception.Create('Arquivo sem planilhas');

    Sheet := Workbook.Sheets[0];

    // --- Validações ANTES de abrir transação (Exit seguro aqui) ---

    if not MapearColunasCadastro(Sheet, ColunasCad) then
    begin
      LogErros.Add('ERRO: Falha ao mapear colunas de cadastro (coluna NOME é obrigatória).');
      Exit;
    end;

    for i := 0 to 11 do
      MesTemColuna[i] := False;

    for Col := 0 to Sheet.ColCount - 1 do
    begin
      Cabecalho := LerCelulaSegura(Sheet, Col, LINHA_CABECALHO);
      IndiceMes := ParseMesAno(Cabecalho);
      if (IndiceMes >= 0) and (IndiceMes <= 11) then
        MesTemColuna[IndiceMes] := True;
    end;

    var TemColunaMes := False;
    for i := 0 to 11 do
      if MesTemColuna[i] then
      begin
        TemColunaMes := True;
        Break;
      end;
    if not TemColunaMes then
    begin
      LogErros.Add('ERRO: Nenhuma coluna de mês válida encontrada para o período alvo.');
      Exit;
    end;

    // --- Transação única para todo o lote ---

    DM.NxDatabase.StartTransaction;
    try
      DM.nxtblContribuintes.DisableControls;
      DM.nxtblContribuintes.Filtered := False;
      DM.nxtblContribuintes.IndexFieldNames := 'NOME_SEM_ACENTO';
      try
        for Linha := LINHA_PRIMEIRO_DADO to Sheet.RowCount - 1 do
        begin
          try
            Nome := LerCelulaSegura(Sheet, ColunasCad.Nome, Linha);
            if Nome.IsEmpty then
            begin
              Inc(Stats.Ignorados);
              Continue;
            end;

            NomeSemAcento := NormalizarNome(Nome);
            JaExiste := DM.nxtblContribuintes.Locate('NOME_SEM_ACENTO', NomeSemAcento, []);
            if JaExiste then
            begin
              DM.nxtblContribuintes.Edit;
              Inc(Stats.Alterados);
            end
            else
            begin
              DM.nxtblContribuintes.Insert;
              Inc(Stats.Incluidos);
            end;

            UpdateField('NOME', Nome);
            if ColunasCad.Regional >= 0 then
              UpdateField('REGIONAL', LerCelulaSegura(Sheet, ColunasCad.Regional, Linha));
            if ColunasCad.Tipo >= 0 then
              UpdateField('TIPO_PAG', LerCelulaSegura(Sheet, ColunasCad.Tipo, Linha));
            if ColunasCad.CPF >= 0 then
              UpdateField('CPF', SoNumeros(LerCelulaSegura(Sheet, ColunasCad.CPF, Linha)));
            if ColunasCad.Telefone >= 0 then
              UpdateField('TELEFONE', ProcessarTelefone(LerCelulaSegura(Sheet, ColunasCad.Telefone, Linha)));
            if ColunasCad.Email >= 0 then
              UpdateField('EMAIL', LerCelulaSegura(Sheet, ColunasCad.Email, Linha));

            DM.nxtblContribuintes.Post;
            IdContrib := DM.nxtblContribuintes.FieldByName('ID_CONTRIB').AsInteger;

            for i := 0 to 11 do
              ValoresMes[i] := 0;

            for Col := 0 to Sheet.ColCount - 1 do
            begin
              Cabecalho := LerCelulaSegura(Sheet, Col, LINHA_CABECALHO);
              IndiceMes := ParseMesAno(Cabecalho);
              if (IndiceMes >= 0) and (IndiceMes <= 11) then
              begin
                ValorCelula := LerCelulaNumero(Sheet, Col, Linha);
                if ValorCelula <> 0 then
                  ValoresMes[IndiceMes] := ValoresMes[IndiceMes] + ValorCelula;
              end;
            end;

            for i := 0 to 11 do
              if MesTemColuna[i] then
              begin
                DeletarContribuicoesDoMes(IdContrib, MesesAlvo[i]);
                InserirContribuicao(IdContrib, MesesAlvo[i], ValoresMes[i]);
              end;

            if (Linha - LINHA_PRIMEIRO_DADO + 1) mod 50 = 0 then
            begin
              Msg(MsgProgresso(Linha - LINHA_PRIMEIRO_DADO + 1, Sheet.RowCount - LINHA_PRIMEIRO_DADO), 1);
              Application.ProcessMessages;
            end;

          except
            on E: Exception do
            begin
              if DM.nxtblContribuintes.State in [dsEdit, dsInsert] then
                try DM.nxtblContribuintes.Cancel; except end;
              Inc(Stats.Erros);
              var NomeErro := LerCelulaSegura(Sheet, ColunasCad.Nome, Linha);
              LogErros.Add(MsgErro(Linha + 1, E.Message, Format('Nome: %s', [NomeErro])));
            end;
          end;
        end;

        Log('Importação concluída. Atualizando visualização...');
      finally
        DM.nxtblContribuintes.Filtered := True;
        DM.nxtblContribuintes.IndexFieldNames := 'regional;nome';
        DM.nxtblContribuintes.EnableControls;
      end;

      DM.NxDatabase.Commit;
    except
      DM.NxDatabase.Rollback;
      raise;
    end;

    // --- Pós-commit: atualização da UI ---

    AtualizaPagamentosGrid;
    AtualizarTitulosMeses;
    DM.nxtblContribuintes.Refresh;

    if LogErros.Count > 0 then
    begin
      Log('');
      Log('=== ERROS ===');
      mmo1.Lines.AddStrings(LogErros);
    end;

    Log('');
    Log('=== CONCLUÍDO ===');
    Log(Stats.ToString);

    Msg('Importação concluída!', 1);
    ShowMessage(Format('Concluído!%s%s%s', [sLineBreak, sLineBreak, Stats.ToString]));

  finally
    Workbook.Free;
    LogErros.Free;
  end;
end;


// ============================================================================
// Demais métodos do formulário (mantidos como no original)
// ============================================================================

procedure TForm1.chkMostrarTodosClick(Sender: TObject);
var
  chk: TCheckBox;
  Checked: Boolean;
  Click: TNotifyEvent;
begin
  chk := (Sender As TCheckBox);
  Checked := chk.Checked;
  Click := chkMostrarTodosClick;
  chk.OnClick := nil;
  if (Sender <> chkMostrarTodos) and Checked then
    chkMostrarTodos.Checked := False;
  try
    chk.Checked := Checked;
    SetFiltro;
  finally
    chk.OnClick := Click;
  end;
end;

procedure TForm1.cmbViewsChange(Sender: TObject);
begin
  try
    DM.nxtblContribuintes.DisableControls;
    frmColunas.DesmarcaTodas;
    case cmbViews.ItemIndex of
      1: begin
           ColunaVisivel('Regional');
           ColunaVisivel('Nome');
           ColunaVisivel('Email');
           ColunaVisivel('Telefone');
           ColunaVisivel('DT_CANCEL');
           ColunaVisivel('DT_ULT_CONTRIB');
           ColunaVisivel('Obs');
           ColunaVisivel('Resultado');
         end;

      2: begin
           ColunaVisivel('Nome');
           ColunaVisivel('Status');
           ColunaVisivel('TIPO_PAG');
           ColunaVisivel('Obs');
           ColunaVisivel('Resultado');
         end;

      3: begin
           ColunaVisivel('Nome');
           ColunaVisivel('Status');
           ColunaVisivel('TIPO_PAG');
           ColunaVisivel('IND_RECEBIDO');
           ColunaVisivel('IND_LIDO');
           ColunaVisivel('IND_RESPONDIDO');
           ColunaVisivel('RESPOSTA');
           ColunaVisivel('ENCAMINHAMENTO');
         end;

      4: begin
           ColunaVisivel('Regional');
           ColunaVisivel('Nome');
           ColunaVisivel('TIPO_PAG');
           ColunaVisivel('VALOR_CONTRIB');
           ColunaVisivel('MES_0');
           ColunaVisivel('MES_1');
           ColunaVisivel('MES_2');
           ColunaVisivel('MES_3');
           ColunaVisivel('MES_4');
           ColunaVisivel('MES_5');
           ColunaVisivel('MES_6');
           ColunaVisivel('MES_7');
           ColunaVisivel('MES_8');
           ColunaVisivel('MES_9');
           ColunaVisivel('MES_10');
           ColunaVisivel('MES_11');
           AtualizarTitulosMeses;
           AtualizaPagamentosGrid;
         end
      else
        begin
          for var i := 0 to dbgrdSocios.Columns.Count - 1 do
            ColunaVisivel(dbgrdSocios.Columns[i].FieldName);
        end;

    end;

    try
      for var i := 0 to dbgrdSocios.Columns.Count - 1 do
        dbgrdSocios.Columns[i].Visible := frmColunas.Checked(dbgrdSocios.Columns[i].FieldName);
    except
    end;

    SetFiltro;
  finally
    DM.nxtblContribuintes.EnableControls;
  end;
end;

procedure TForm1.ColunaVisivel(Campo: string);
begin
  frmColunas.MarcaColuna(Campo);
end;

procedure TForm1.dbgrdSociosDblClick(Sender: TObject);
var
  ColIndex: Integer;
  ColName: string;
  MouseCoord: TGridCoord;
const
  CamposValidos: array[0..5] of string = ('IND_RECEBIDO', 'IND_LIDO', 'IND_RESPONDIDO', 'IND_PAGO', 'RESPOSTA', 'ENCAMINHAMENTO');
begin
  MouseCoord := dbgrdSocios.MouseCoord(Mouse.CursorPos.X - dbgrdSocios.ClientOrigin.X,
                                       Mouse.CursorPos.Y - dbgrdSocios.ClientOrigin.Y);
  ColIndex := MouseCoord.X;
  if (ColIndex >= 0) and (ColIndex <= dbgrdSocios.Columns.Count) then
    ColName := AnsiUpperCase(dbgrdSocios.Columns[ColIndex - 1].FieldName)
  else
    Exit;

  if MatchStr(AnsiUpperCase(ColName), CamposValidos) then
    frmComunicacao.Showmodal
  else
    frmEdit.Abrir(False);   // False = modo consulta
end;

procedure TForm1.dbgrdSociosDrawColumnCell(Sender: TObject; const Rect: TRect; DataCol: Integer; Column: TColumn; State: TGridDrawState);
  procedure MudaCor (Fundo,Fonte: TColor; Negrito: boolean = False);
  begin
    with dbgrdSocios.Canvas do
    begin
      Brush.Color := Fundo;
      Font.Color  := Fonte;
      if Negrito then
        Font.Style := [fsBold]
      else
        Font.Style := [];
      dbgrdSocios.DefaultDrawDataCell(rect,Column.Field,State);
    end;

  end;

begin
  if DM.nxtblContribuintes.FieldByName('MARK').AsString <> '' then
    MudaCor(clGreen, clWhite, True);
  if DM.nxtblContribuintes.FieldByName('tag').AsString = 'NOME=' then
    Mudacor(clYellow, clRed);
  if gdFocused in State then
    Mudacor(Font.Color,Brush.Color);
end;

procedure TForm1.dbgrdSociosTitleClick(Column: TColumn);
begin
  if (Column.FieldName = 'NOME') then
    DM.SetaIndice('IND_NOME');
  if (Column.FieldName = 'REGIONAL') then
    DM.SetaIndice('IND_REGIONAL');
  if (Column.FieldName = 'TELEFONE') then
    DM.SetaIndice('IND_TELEFONE');
  if (Column.FieldName = 'TIPO_PAG') then
    DM.SetaIndice('IND_TIPO_PAG');
end;

procedure TForm1.dbgrdSociosMouseWheelDown(Sender: TObject; Shift: TShiftState;
  MousePos: TPoint; var Handled: Boolean);
begin
  dbgrdSocios.DataSource.DataSet.MoveBy(PAGE_ROLL);
  Handled := True;
end;

procedure TForm1.dbgrdSociosMouseWheelUp(Sender: TObject; Shift: TShiftState;
  MousePos: TPoint; var Handled: Boolean);
begin
  dbgrdSocios.DataSource.DataSet.MoveBy(-PAGE_ROLL);
  Handled := True;
end;

procedure TForm1.dbnvgrClick(Sender: TObject; Button: TNavigateBtn);
begin
  case Button of
   nbInsert:  frmEdit.ShowModal;
   nbEdit:    frmEdit.ShowModal;
  end;
end;

procedure TForm1.edtPesqNomeEnter(Sender: TObject);
begin
  edtPesqNome.Text := '';
end;

procedure TForm1.edtPesqNomeKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if Key = VK_RETURN then
  begin
    if (frmFind.ModalResult = mrNone) and (Trim(edtPesqNome.Text) <> '') then
    begin
      frmFind.Find(DM.nxtblContribuintes, 'nome', Trim(edtPesqNome.Text));
      edtPesqNome.Clear;
    end;

  end
  else
    frmFind.ModalResult := mrNone;
end;


// ============================================================================
// NOVA IMPLEMENTAÇÃO PARA WHATSAPP
// ============================================================================

function TForm1.WhatsApp: TWhatsAppControl;
begin
  if FWhatsApp = nil then
    FWhatsApp := TWhatsAppControl.Create;  // Lança exceção se não achar WhatsApp
  Result := FWhatsApp;
end;

procedure TForm1.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  FreeAndNil(FWhatsApp);
  // CoUninitialize não é mais necessário, pois a classe faz isso no destructor
end;

procedure TForm1.FormResize(Sender: TObject);
begin
  frmResultadoEnvio.Left := Self.Left;
  frmResultadoEnvio.Top := Self.Top + Self.Height - frmResultadoEnvio.Height - 200;
end;

procedure TForm1.FormShow(Sender: TObject);
begin
  pgcBotoes.ActivePage := tsContatos;
  frameSenhaDesbloqueio.Visible := False;
  AtualizarTitulosMeses;
  ControlesReadOnly(pnl1, True);
  ControlesReadOnly(pnl6, True);
  SetFiltro;
  Self.Width := (Screen.Width div 2);
  Self.Left := Screen.Width div 2;
  Self.Top := 0;
  Self.Height := Screen.Height - 20;
  mniWhatsDenior.Visible := InDesign;
  cmbViews.ItemIndex := 4;
  cmbViewsChange(nil);
end;

procedure TForm1.frameSenhaDesbloqueioedtSenhaChange(Sender: TObject);
begin
  ControlesReadOnly(pnl1, Trim(frameSenhaDesbloqueio.edtSenha.Text) <> '4321');
  ControlesReadOnly(pnl6, Trim(frameSenhaDesbloqueio.edtSenha.Text) <> '4321');
end;

procedure TForm1.SetFiltro;
begin
  DM.nxtblContribuintes.Filter := GetFiltro;
  edtFiltro.Hint := DM.nxtblContribuintes.Filter;
  AtualizaPagamentosGrid;
  MsgListados;
end;

function TForm1.GetFiltro: string;
begin
  Result := '';
  if chkMostrarTodos.Checked then
    Exit
  else
  begin
    Result := '';
    if chkComCPF.Checked then
      Result := Result + 'AND (CPF <> 0) AND (CPF IS NOT NULL)';
    if chkPgPIX.Checked then
      Result := Result + 'AND (TIPO_PAG=''PIX'')';
    if (chkSite.Checked and chkPOA.Checked) then
      Result := Result + 'AND ((REGIONAL=''SITE'') OR (REGIONAL=''PORTO ALEGRE''))'
    else
    begin
      if chkSite.Checked then
        Result := Result + 'AND (REGIONAL=''SITE'')';
      if chkPOA.Checked then
        Result := Result + 'AND (REGIONAL=''PORTO ALEGRE'')';
    end;

    if chkAtrasados.Checked then
      Result := Result + 'AND (MES_11=0)';
    if chkMsgNaoEnviada.Checked then
      Result := Result + 'AND (RESULTADO IS NULL)';
    if chkMarcados.Checked then
      Result := Result + 'AND (MARK <> '''')';
    if Result <> '' then
      Result := Copy(Result, 5, Length(Result));
    if Trim(edtFiltro.Text) <> '' then
      if Result <> '' then
        Result := Trim(edtFiltro.Text) + ' AND (' + Result + ')'
      else
        Result := Trim(edtFiltro.Text);
  end;
end;

procedure TForm1.mniAlterarClick(Sender: TObject);
begin
  DM.nxtblContribuintes.Edit;
  if frmEdit.EditarVerPagtos then
    AtualizaPagamentosGrid;
end;

procedure TForm1.mniCopiarClick(Sender: TObject);
begin
  Clipboard.AsText := mmo1.Text;
end;

procedure TForm1.mniDeletarClick(Sender: TObject);
begin
  if not MsgOk('Excluir contato?') then Exit;
  DM.ExecTransacao(
    procedure
    begin
      DM.nxtblContribuintes.Delete;
    end);
end;

procedure TForm1.mniIncluirClick(Sender: TObject);
begin
  DM.nxtblContribuintes.Insert;
  frmEdit.ShowModal;
end;

procedure TForm1.mniLimparClick(Sender: TObject);
begin
  mmo1.Clear;
end;

procedure TForm1.mniDesmarcarClick(Sender: TObject);
begin
  DM.ExecTransacao(
    procedure
    begin
      DM.nxtblContribuintes.Edit;
      DM.nxtblContribuintes.FieldByName('MARK').AsString := '';
      DM.nxtblContribuintes.Post;
    end);
end;

procedure TForm1.mniLimparResultadoClick(Sender: TObject);
begin
  if MessageDlg('Deseja limpar o resultado desta linha?',
                mtConfirmation, [mbYes, mbNo], 0) = mrYes then
  begin
    DM.ExecTransacao(
      procedure
      begin
        DM.nxtblContribuintes.Edit;
        DM.nxtblContribuintes.FieldByName('resultado').Clear;
        DM.nxtblContribuintes.Post;
      end);
  end;
end;

procedure TForm1.mniDesmarcarTodosClick(Sender: TObject);
begin
  DM.nxtblContribuintes.DisableControls;
  DM.nxtblContribuintes.Filtered := False;
  try
    DM.nxtblContribuintes.First;
    while not DM.nxtblContribuintes.EOF do
    begin
      DM.ExecTransacao(
        procedure
        begin
          DM.nxtblContribuintes.Edit;
          DM.nxtblContribuintes.FieldByName('MARK').AsString := '';
          DM.nxtblContribuintes.Post;
        end);
      DM.nxtblContribuintes.Next;
    end;

  finally
    DM.nxtblContribuintes.EnableControls;
    DM.nxtblContribuintes.Filtered := True;
    DM.nxtblContribuintes.First;
  end;
end;



// Método UmaMsgWhats (mantido praticamente igual, só muda a chamada de EnviarMsgWhats)
procedure TForm1.UmaMsgWhats(pNome, pTelefone: string; pValorContrib: Currency);
var
  Mensagem: string;
  Tipo, Descricao: string;
  Telefone: TTelefone;
begin
  Mensagem := SubstituirTokens(DM.TextoWhats, pNome, pValorContrib);
  if Trim(DM.TextoWhats) = '' then
    raise Exception.Create('Não foi selecionada mensagem a enviar');

  if Trim(pTelefone) = '' then
  begin
    DM.ExecTransacao(
      procedure
      begin
        DM.GravaHistorico('SEM_CONTATO', 'Não tenho o WhatsApp desse contato');
      end);
    Exit;
  end;

  try
    if not TTelefone.GetIsCelular(pTelefone) then
    begin
      DM.ExecTransacao(
        procedure
        begin
          DM.GravaHistorico('SEM_CONTATO', 'Não é celular');
        end);
      Exit;
    end;


    Telefone := TTelefone.Create(pTelefone);
    try
      EnviarMsgWhats(Telefone.Get9digitos, Mensagem, pValorContrib);
    finally
      Telefone.Free;
    end;

    frmResultadoEnvio.ShowModal;

    case frmResultadoEnvio.Acao of
      monSeguir:         Tipo := 'WHATS_OK';
      monFalha:          Tipo := 'WHATS_FALHA';
      monTentar9digitos: Tipo := 'WHATS_FALHA';
      monParar:          Tipo := 'WHATS_PAROU';
    end;
    Descricao := frmResultadoEnvio.Descricao;

    DM.ExecTransacao(
      procedure
      begin
        DM.GravaHistorico(Tipo, Descricao);
      end);

    if frmResultadoEnvio.Acao = monParar then
      Abort;

  except
    on E: EAbort do raise;
    on E: Exception do
    begin
      DM.ExecTransacao(
        procedure
        begin
          DM.GravaHistorico('ERRO', 'Erro: ' + E.Message);
        end);
      ShowMessage('Erro ao enviar WhatsApp: ' + E.Message);
    end;
  end;
end;

procedure TForm1.mniWhatsDeniorClick(Sender: TObject);
begin
  if DM.TextoWhats = '' then
    raise Exception.Create('Não há mensagem a enviar. Clique no botão "Texto Whats" antes.');
  UmaMsgWhats('Denior José Machado', '5198718965', 5.10);
end;

procedure TForm1.WM_MOVE(var Message: TWMMove);
begin
  try
    frmResultadoEnvio.Left := Self.Left;
    frmResultadoEnvio.Top := Self.Top + Self.Height - frmResultadoEnvio.Height;
  except
  end;
end;


function TForm1.ValorContrib(pUpdate: boolean = False): Currency;
var
  i: Integer;
  Valor: Currency;
  CampoMes: string;
begin
  Result := DM.nxtblContribuintes.FieldByName('valor_contrib').AsCurrency;
  if Result > 0.0 then
    Exit;

  // Pesquisa o último valor > 0 de MES_11 até MES_0
  Result := 0;
  for i := 11 downto 0 do
  begin
    CampoMes := 'MES_' + IntToStr(i);
    Valor := DM.nxtblContribuintes.FieldByName(CampoMes).AsCurrency;
    if Valor > 0.0 then
    begin
      Result := Valor;
      Break;
    end;
  end;

  if pUpdate then
    if Valor > 0 then
      DM.ExecTransacao(
        procedure
        begin
          DM.nxtblContribuintes.Edit;
          DM.nxtblContribuintes.FieldByName('valor_contrib').AsCurrency := Valor;
          DM.nxtblContribuintes.Post;
        end);
end;


procedure TForm1.mniEnviarWhatsClick(Sender: TObject);
begin
  if DM.TextoWhats = '' then
    raise Exception.Create('Não há mensagem a enviar. Clique no botão "Texto Whats" antes.');
  UmaMsgWhats(
    DM.nxtblContribuintes.FieldByName('nome').AsString,
    DM.nxtblContribuintes.FieldByName('telefone').AsString,
    ValorContrib(True));
end;

procedure TForm1.btnEnviarWhatsClick(Sender: TObject);
var
  Total, Enviados, Falhas: Integer;
  Progresso: Double;
  Interrompido: Boolean;
begin
  if DM.TextoWhats = '' then
    raise Exception.Create('Não há mensagem a enviar. Clique no botão "Texto Whats" antes.');

  mmo1.Lines.Clear;
  Total        := 0;
  Enviados     := 0;
  Falhas       := 0;
  Interrompido := False;
  DM.nxtblContribuintes.First;
  while not DM.nxtblContribuintes.EOF and not Interrompido do
  begin
    if (DM.nxtblContribuintes.FieldByName('telefone').AsString <> '') then
    begin
      Inc(Total);
      try
        UmaMsgWhats(
          DM.nxtblContribuintes.FieldByName('nome').AsString,
          DM.nxtblContribuintes.FieldByName('telefone').AsString,
          DM.nxtblContribuintes.FieldByName('valor_contrib').AsCurrency);
        case frmResultadoEnvio.Acao of
          monSeguir: Inc(Enviados);
          monParar:  begin Inc(Falhas); Interrompido := True; end;
          else       Inc(Falhas);
        end;
        Progresso := (Enviados + Falhas) / Total * 100;
        AddToMemo(mmo1, Format('Progresso: %.2f%% - Enviados: %d - Falhas: %d',
          [Progresso, Enviados, Falhas]));
        Application.ProcessMessages;
      except
        on E: EAbort do Interrompido := True;
        else Inc(Falhas);
      end;
    end;
    DM.nxtblContribuintes.Next;
  end;
  ShowMessage(Format('Envio concluído! Enviados: %d - Falhas: %d%s',
    [Enviados, Falhas, IfThen(Interrompido, ' (interrompido)', '')]));
end;

procedure TForm1.mniMarcarClick(Sender: TObject);
begin
  DM.ExecTransacao(
    procedure
    begin
      DM.nxtblContribuintes.Edit;
      DM.nxtblContribuintes.FieldByName('MARK').AsString := ' #MARK';
      DM.nxtblContribuintes.Post;
    end);

  DM.nxtblContribuintes.Next;
end;

procedure TForm1.mniPagar1Click(Sender: TObject);
begin
  if DM.nxtblContribuintes.FieldByName('VALOR_CONTRIB').AsFloat > 0.0 then
  begin
    DM.AtualizaContribuicao(DM.nxtblContribuintes.FieldByName('ID_CONTRIB').AsInteger, Now, DM.nxtblContribuintes.FieldByName('VALOR_CONTRIB').AsFloat);
    AtualizaPagamentosGrid;
    ShowMessage('Pagamento efetivado com o valor ' + DM.nxtblContribuintes.FieldByName('VALOR_CONTRIB').AsString
       + #13#10'Caso o valor seja diferente use a opção editar e o modifique na lista de pagamentos.');
  end
  else
    if frmEdit.EditarVerPagtos then
      AtualizaPagamentosGrid;
end;

procedure TForm1.mniPARTE1Click(Sender: TObject);
var
  NovoObs: string;
begin
  NovoObs := DM.nxtblContribuintes.FieldByName('Obs').AsString + ' #' + Copy((Sender as TMenuItem).Caption, 3, 99);
  DM.ExecTransacao(
    procedure
    begin
      DM.nxtblContribuintes.Edit;
      DM.nxtblContribuintes.FieldByName('Obs').AsString := NovoObs;
      DM.nxtblContribuintes.Post;
    end);
end;

procedure TForm1.mniSalvarcomoClick(Sender: TObject);
begin
  if not dlgSave.Execute then Exit;
  mmo1.Lines.SaveToFile(dlgSave.FileName);
  ShowMessage('Arquivo salvo: ' + dlgSave.FileName);
end;

procedure TForm1.Msg(str: String; n: integer);
begin
  statusBar.Panels[n].Text := str;
  statusBar.Refresh;
end;

procedure TForm1.MsgListados;
begin
  Msg(IntToStr(DM.nxtblContribuintes.RecordCount) + ' listados', 0);
end;

procedure TForm1.pgcBotoesChange(Sender: TObject);
begin
  frameSenhaDesbloqueio.Visible := (pgcBotoes.ActivePage = tsManutencao) or (pgcBotoes.ActivePage = tsContatos);
end;

procedure TForm1.pnlSplitterClick(Sender: TObject);
begin
  pnlSplitter.Visible := False;
  pnlLateral.Visible := not pnlLateral.Visible;
  pnlSplitter.Visible := True;
end;

procedure TForm1.pnlSplitterResize(Sender: TObject);
begin
  img.Top := pnlSplitter.Height div 2;
end;

procedure TForm1.AtualizaPagamentosGrid;
var
  Bookmark: TBookmark;
  IdContrib: Integer;
  MesContrib: TDateTime;
  Valor: Double;
  MesesAlvo: array[0..11] of TDateTime;
  DataBase: TDateTime;
begin
  // Determina os últimos 12 meses (igual ao da importação)
  DataBase := IncMonth(StartOfTheMonth(Now), -12);
  for var i := 0 to 11 do
    MesesAlvo[i] := IncMonth(DataBase, i);

  // Salva posição atual
  Bookmark := DM.nxtblContribuintes.GetBookmark;
  try
    DM.nxtblContribuintes.DisableControls;
    DM.nxtblContribuintes.First;
    while not DM.nxtblContribuintes.Eof do
    begin
      IdContrib := DM.nxtblContribuintes.FieldByName('ID_CONTRIB').AsInteger;

      // Inicia edição
      DM.ExecTransacao(
        procedure
        begin
          DM.nxtblContribuintes.Edit;

          // Zera todos os campos MES_0 a MES_11
          for var i := 0 to 11 do
            DM.nxtblContribuintes.FieldByName('MES_' + IntToStr(i)).AsFloat := 0;

          // Busca contribuições deste contribuinte (usando Locate ou filtro)
          // Opção 1: usar filtro rápido - mais eficiente que percorrer todas
          DM.nxtblContribuicoes.Filter := 'ID_CONTRIB = ' + IntToStr(IdContrib);
          DM.nxtblContribuicoes.Filtered := True;
          try
            DM.nxtblContribuicoes.First;
            while not DM.nxtblContribuicoes.Eof do
            begin
              MesContrib := DM.nxtblContribuicoes.FieldByName('MES_ANO').AsDateTime;
              Valor := DM.nxtblContribuicoes.FieldByName('VALOR').AsFloat;
              for var i := 0 to 11 do
                if MesesAlvo[i] = MesContrib then
                begin
                  DM.nxtblContribuintes.FieldByName('MES_' + IntToStr(i)).AsFloat := Valor;
                  Break;
                end;

              if DM.nxtblContribuintes.FieldByName('VALOR_CONTRIB').AsCurrency = 0.0 then
                DM.nxtblContribuintes.FieldByName('VALOR_CONTRIB').AsCurrency := ValorContrib;

              DM.nxtblContribuicoes.Next;
            end;
          finally
            DM.nxtblContribuicoes.Filtered := False;
          end;

          DM.nxtblContribuintes.Post;
        end);

      DM.nxtblContribuintes.Next;
    end;
  finally
    DM.nxtblContribuintes.EnableControls;
    // Tenta retornar à posição original
    if DM.nxtblContribuintes.BookmarkValid(Bookmark) then
      DM.nxtblContribuintes.GotoBookmark(Bookmark);
    DM.nxtblContribuintes.FreeBookmark(Bookmark);
  end;
end;

procedure TForm1.AtualizarTitulosMeses;
var
  i, Indice: Integer;
  Data: TDateTime;
  Col: TColumn;
  Campo: string;
begin
  for i := 0 to dbgrdSocios.Columns.Count - 1 do
  begin
    Col := dbgrdSocios.Columns[i];
    Campo := Col.FieldName;
    if Copy(Campo, 1, 4) = 'MES_' then
    begin
      Indice := StrToIntDef(Copy(Campo, 5, MaxInt), -1);
      if (Indice >= 0) and (Indice <= 11) then
      begin
        Data := IncMonth(StartOfTheMonth(Now), -12 + Indice);
        Col.Title.Caption := Format('%02d/%04d', [MonthOf(Data), YearOf(Data)]);
      end;
    end;
  end;
end;

procedure TForm1.btnCarregarValoresPgClick(Sender: TObject);
var
  MesAtual: TDateTime;
  CampoMes: string;
  Posic: integer;

begin
  MesAtual := Now;
  DM.nxtblContribuintes.Filtered := False;
  DM.nxtblContribuintes.DisableControls;
  try
    DM.nxtblContribuintes.First;
    while not DM.nxtblContribuintes.EOF do
    begin
      DM.ExecTransacao(
        procedure
        begin
          DM.nxtblContribuintes.Edit;
          for var Mes := 0 to 11 do
            DM.nxtblContribuintes.FieldByName('MES_' + IntTostr(Mes)).AsFloat := 0.0;

          DM.nxtblContribuicoes.Filter := 'ID_CONTRIB=' + DM.nxtblContribuintes.FieldByName('ID_CONTRIB').AsString;
          DM.nxtblContribuicoes.Filtered := True;
          DM.nxtblContribuicoes.First;
          while not DM.nxtblContribuicoes.EOF do
          begin
            Posic := MonthsBetween(DM.nxtblContribuicoes.FieldByName('MES_ANO').AsDateTime, MesAtual);
            if Posic < 12 then
              CampoMes := 'MES_' + IntToStr(Posic)
            else
              CampoMes := '';

            if CampoMes <> '' then
              DM.nxtblContribuintes.FieldByName(CampoMes).AsFloat := DM.nxtblContribuicoes.FieldByName('VALOR').AsFloat;

            DM.nxtblContribuicoes.Next;
          end;

          DM.nxtblContribuicoes.Filtered := False;
          DM.nxtblContribuintes.Post;
        end);

      DM.nxtblContribuintes.Next;
    end;

  finally
    DM.nxtblContribuintes.Filtered := True;
    DM.nxtblContribuintes.EnableControls;
  end;
end;

procedure TForm1.btnColunasClick(Sender: TObject);
begin
  frmColunas.Top := Self.Top + btnColunas.Height;
  frmColunas.Left := Self.Left;
  frmColunas.ShowModal;
  for var i := 0 to dbgrdSocios.Columns.Count - 1 do
    dbgrdSocios.Columns[i].Visible := frmColunas.Checked(dbgrdSocios.Columns[i].FieldName);
end;

procedure TForm1.btnLimpaResultadosClick(Sender: TObject);
begin
  DM.nxtblContribuicoes.DisableControls;
  DM.nxtblContribuicoes.Filtered := False;
  DM.nxtblContribuicoes.First;
  try
    while not DM.nxtblContribuicoes.EOF do
      DM.ExecTransacao(
        procedure
        begin
          DM.nxtblContribuicoes.Delete;
        end);
  finally
    DM.nxtblContribuicoes.Filtered := False;
    DM.nxtblContribuicoes.First;
    DM.nxtblContribuicoes.EnableControls;
  end;
end;

procedure TForm1.Button2Click(Sender: TObject);
begin
  DM.nxtblContribuintes.DisableControls;
  DM.nxtblContribuintes.Filter := 'tag <> ''''';  // duas aspas simples
  DM.nxtblContribuintes.Filtered := True;
  DM.nxtblContribuintes.First;
  try
    while not DM.nxtblContribuintes.EOF do
    begin
      DM.ExecTransacao(
        procedure
        begin
          DM.nxtblContribuintes.Edit;
          DM.nxtblContribuintes.FieldByName('tag').AsString := '';
          DM.nxtblContribuintes.Post;
        end);

      DM.nxtblContribuintes.Next;
    end;

  finally
    DM.nxtblContribuintes.Filtered := False;
    DM.nxtblContribuintes.First;
    DM.nxtblContribuintes.EnableControls;
  end;
end;


procedure TForm1.Button8Click(Sender: TObject);
begin
  frmTxtWhats.ShowModal;
//WhatsApp.TestarCaptura;
end;


function TForm1.GerarCodCopiaCola(const pChavePix: string; pValor: Currency): string;
var
  Nome, Cidade, Valor, Part1: string;
begin
                  LogDebug('GerarCodCopiaCola');
  Nome   := 'PSTU CIDADE SAO PAULO';
  Cidade := 'SAO PAULO';
  Valor := FormatarValorPix(pValor);
  Part1 := '000201010211' +
           '26' + IntToStr(Length(pChavePix) + 22) + '0014br.gov.bcb.pix01' +
           Format('%.2d', [Length(pChavePix)]) + pChavePix +
           '520400005303986' +
           '54' + Format('%.2d', [Length(Valor)]) + Valor +
           '5802BR' +
           '59' + Format('%.2d', [Length(Nome)]) + Nome +
           '60' + Format('%.2d', [Length(Cidade)]) + Cidade +
           '62070503***' +
           '6304';
  Result := Part1 + CalcularCRC16(Part1);
end;

function TForm1.FormatarValorPix(pValorNum: Currency): string;
var
  FS: TFormatSettings;
begin
  FS := TFormatSettings.Create;
  FS.DecimalSeparator := '.';
  FS.ThousandSeparator := #0;
  Result := FormatFloat('0.00', pValorNum, FS);
end;

procedure TForm1.GerarQRcode(pValor: Currency);
var
  QRCode: TDelphiZXingQRCode;
  Bitmap: TBitmap;
  Row, Col, Scale: integer;
begin
                  LogDebug('GerarQRcode');
  QRCode := TDelphiZXingQRCode.Create;
  Bitmap := TBitmap.Create;
  try
    QRCode.Data := GerarCodCopiaCola(CHAVE_PIX, pValor);
    QRCode.QuietZone := 4;
    Scale := 10;
    Bitmap.SetSize(QRCode.Columns * Scale, QRCode.Rows * Scale);
    for Row := 0 to QRCode.Rows - 1 do
      for Col := 0 to QRCode.Columns - 1 do
      begin
        if QRCode.IsBlack[Row, Col] then
          Bitmap.Canvas.Brush.Color := clBlack
        else
          Bitmap.Canvas.Brush.Color := clWhite;
        Bitmap.Canvas.FillRect(Rect(Col * Scale, Row * Scale, (Col + 1) * Scale, (Row + 1) * Scale));
      end;

    Clipboard.Assign(Bitmap);
  finally
    QRCode.Free;
    Bitmap.Free;
  end;
end;


procedure TForm1.FazerPesquisa(const TermoPesquisa: string);
begin
  // AutoEnter=True: pressiona Enter abrindo o 1º resultado da pesquisa
  WhatsApp.AbrirConversa(TermoPesquisa, True);
  // Garante foco no campo de mensagem antes de devolver controle ao usuário
  WhatsApp.AguardarCampoMensagem(4000);
end;


procedure TForm1.LimparCampoPesquisa;
begin
  WhatsApp.LimparCampoPesquisa;
end;


procedure TForm1.EnviarMsgWhats(pNumeroWhats, pMensagem: string; pValor: Currency);
const
  CMD_NENHUM     = 0;
  CMD_ENVIAR     = 1;
  CMD_QRCODE     = 2;
  CMD_CODPIX     = 3;
  CMD_QUEBRA     = 4;
var
  CodigoComando: Integer;
  frmConfirma: TfrmConfirmaContato;
  NomeContato: string;

  procedure EnviarTexto(const Texto: string);
  begin
    if Trim(Texto) <> '' then
      WhatsApp.ColarTexto(Texto, True);
  end;

  procedure EnviarQRCode;
  begin
    GerarQRcode(pValor);
    WhatsApp.ColarImagem(True);
  end;

  procedure EnviarCopiaCola;
  begin
    WhatsApp.ColarTexto(GerarCodCopiaCola(CHAVE_PIX, pValor), True);
  end;

  procedure EnviarQuebra;
  begin
    WhatsApp.ColarTexto(#$200B, True);
  end;

  function ExtrairComando(var pTextoAenviar, pTexto: string): Integer;
  var
    PosArroba: integer;

    function IdentComando(var pTexto: string): integer;
    var
      TxtComando: string;
      fim: integer;
    begin
      fim := Pos(' ', pTexto);
      if fim = 0 then
        fim := Length(pTexto) + 1;

      TxtComando := Trim(LowerCase(Copy(pTexto, 1, fim - 1)));

      Result := CMD_NENHUM;

      if StartsText('@enviar', TxtComando) then
        Result := CMD_ENVIAR
      else if StartsText('@qrcode', TxtComando) then
        Result := CMD_QRCODE
      else if StartsText('@codpix', TxtComando) then
        Result := CMD_CODPIX
      else if StartsText('@quebra', TxtComando) then
        Result := CMD_QUEBRA;

      if Result <> CMD_NENHUM then
        pTexto := Copy(pTexto, fim, Length(pTexto))
      else
        pTexto := Copy(pTexto, 2, Length(pTexto));
    end;

  begin
    Result := CMD_NENHUM;
    pTextoAenviar := '';
    PosArroba := Pos('@', pTexto);

    if PosArroba = 0 then
    begin
      pTextoAenviar := pTexto;
      pTexto := '';
      Result := CMD_ENVIAR;
      Exit;
    end;

    if PosArroba > 1 then
    begin
      pTextoAenviar := Copy(pTexto, 1, PosArroba - 1);
      pTexto := Copy(pTexto, PosArroba, Length(pTexto));
    end;

    Result := IdentComando(pTexto);

    case Result of
      CMD_ENVIAR:
      begin
        PosArroba := Pos('@', pTexto);
        if PosArroba > 0 then
        begin
          pTextoAenviar := pTextoAenviar + Copy(pTexto, 1, PosArroba - 1);
          pTexto := Copy(pTexto, PosArroba, Length(pTexto));
        end
        else
        begin
          pTextoAenviar := pTextoAenviar + pTexto;
          pTexto := '';
        end;
      end;

      CMD_QRCODE, CMD_CODPIX, CMD_QUEBRA:
      begin
        PosArroba := Pos('@', pTexto);
        if PosArroba > 0 then
          pTexto := Copy(pTexto, PosArroba, Length(pTexto))
        else
          pTexto := '';
      end;
    end;

    pTextoAenviar := Trim(pTextoAenviar);
  end;

  procedure ProcessarMensagem(const Mensagem: string);
  var
    TextoAtual, TextoAenviar: string;
  begin
    TextoAtual := Mensagem;

    while Length(TextoAtual) > 0 do
    begin
      CodigoComando := ExtrairComando(TextoAenviar, TextoAtual);

      if (CodigoComando = CMD_NENHUM) and (TextoAEnviar = '') then
        Break;

      if TextoAenviar <> '' then
        EnviarTexto(TextoAenviar);

      case CodigoComando of
        CMD_ENVIAR:
          ;

        CMD_QRCODE:
          EnviarQRCode;

        CMD_CODPIX:
          EnviarCopiaCola;

        CMD_QUEBRA:
          EnviarQuebra;
      end;
    end;
  end;

begin
  // Pega nome do contato do dataset
  NomeContato := DM.nxtblContribuintes.FieldByName('nome').AsString;

  // Mostra form de confirmação
  frmConfirma := TfrmConfirmaContato.Create(nil);
  try
    // Configura o form
    frmConfirma.ConfigurarContato(pNumeroWhats, NomeContato);

    // Define callback para pesquisa
    frmConfirma.OnPesquisar := procedure(TermoPesquisa: string)
    begin
      FazerPesquisa(TermoPesquisa);
    end;

    // Mostra form e aguarda decisão do usuário
    if frmConfirma.ShowModal = mrOk then
    begin
      // Conversa já aberta desde FazerPesquisa — só traz o WhatsApp de volta ao foco
      WhatsApp.GarantirFocoWhatsApp;
      ProcessarMensagem(pMensagem);
      Clipboard.Clear;
    end
    else
    begin
      // Usuário cancelou
      raise Exception.Create('Cancelado pelo usuário');
    end;
  finally
    frmConfirma.Free;
  end;
end;

end.
