unit UfrmPesq;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ComCtrls, ShellAPI,  Clipbrd,  System.StrUtils,
  Vcl.ExtCtrls, Vcl.Imaging.pngimage, Vcl.AppEvnts, Vcl.Grids;

type
  ECritDados = class(Exception);

  TContato = class
    FMatricula: string;
    FNome:      string;
    FAmigos:    string;
    FCidade:    string;
    FEmpresa:   string;
    FTelPerfil: string;
    FPerfil:    string;
    FRespMsg1:  string;
    FRespMsg2:  string;
    FWhats:     string;
    FObs:       string;
    FChecked:   string;
    constructor Create(pMatricula, pNome: string;
                       pAmigos: string = ''; pCidade: string = ''; pEmpresa: string = ''; pTelPerfil: string = '';
                       pPerfil: string = ''; pRespMsg1: string = ''; pRespMsg2: string = ''; pWhats: string = ''; pObs: string = ''; pChecked: string = '');
    procedure Atualiza(pAmigos: string; pCidade: string; pEmpresa: string; pTelPerfil: string;
                       pPerfil: string; pRespMsg1: string; pRespMsg2: string; pWhats: string; pObs: string; pChecked: string);

    procedure Check(Value: string);
  end;

  TfrmPesqFacebook = class(TForm)
    pnlHeader: TPanel;
    lbl1: TLabel;
    edtComplemento: TEdit;
    rbIrParaPesq: TRadioButton;
    rbApenasCopiar: TRadioButton;
    lbl4: TLabel;
    pnlResultados: TPanel;
    btnSalvarResultado: TButton;
    btnCancelarEstaPesquisa: TButton;
    lbl5: TLabel;
    Label1: TLabel;
    lbl7: TLabel;
    lbl8: TLabel;
    lbl9: TLabel;
    edtAmigo: TEdit;
    rgCidade: TRadioGroup;
    pnl4: TPanel;
    lbl6: TLabel;
    edtPerfil: TEdit;
    edtEmpresa: TEdit;
    edtTelPerfil: TEdit;
    edtMatriculaNome: TEdit;
    btnCopiar: TButton;
    mmoObsContato: TMemo;
    pnlEmEdicao: TPanel;
    mmoObs: TMemo;
    btnNaoEncontrado: TButton;
    gridNomes: TStringGrid;
    btnCarregarDaSelecao: TButton;
    btnCarregarArquivo: TButton;
    procedure FormShow(Sender: TObject);
    procedure pnlLinkFormulárioClick(Sender: TObject);
    procedure btnCancelarEstaPesquisaClick(Sender: TObject);
    procedure btnSalvarResultadoClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure mmoObsContatoEnter(Sender: TObject);
    procedure btnCopiarClick(Sender: TObject);
    procedure btnNaoEncontradoClick(Sender: TObject);
    procedure gridNomesClick(Sender: TObject);
    procedure btnCarregarArquivoClick(Sender: TObject);
    procedure btnCarregarDaSelecaoClick(Sender: TObject);
  private
    { Private declarations }
    FEmDigitacao, FCarregando: boolean;
    FNumeroDeResultadosCarregados: integer;
    FArquivosCarregados: boolean;

    procedure SetEmDigitacao(Value: boolean);
    procedure LimpaFormulario;
    procedure SalvaArqUmResultado(pContato: TContato);
    procedure SalvaArqTodosResultados;
    procedure CarregaResultados;
    procedure CarregarLista;
    procedure CarregaSelecao;
    procedure HabilitaDigitacao(pHabilitar: Boolean = True);
    procedure FreeContatos;

    {StringGrid}
    procedure PreencheColunaSit(Linha: integer; pChecked: string);
    procedure AcrescentaLinha(linha: integer);
    function GetSelectedContato: TContato;
    function GetSelectedNome: string;
    procedure SetCell(coluna, linha: integer; str: string);
    procedure SetContato(linha: integer; contato: TContato);
    procedure SetColunaInSelected(coluna: integer; str: string);
    procedure SetChecked(linha: integer; pChecked: string);
  public
    { Public declarations }
    property EmDigitacao: boolean read FEmDigitacao write SetEmDigitacao;
  end;

var
  frmPesqFacebook: TfrmPesqFacebook;

const
  NOME_ARQ_RESULTADOS = 'resultados.csv';
  NOME_ARQ_NOMES      = 'nomes.csv';
  NOME_ARQ_OBS        = 'obs.txt';


  function EncodeURIComponent(const ASrc: string): UTF8String;


implementation

uses
  UExtrato, UTelefone, funcoes, UDM;



{$R *.dfm}

{ TContato }

procedure TContato.Atualiza(pAmigos, pCidade, pEmpresa, pTelPerfil, pPerfil, pRespMsg1, pRespMsg2, pWhats, pObs, pChecked: string);
begin
  FAmigos := pAmigos;
  FCidade := pCidade;
  FEmpresa := pEmpresa;
  FTelPerfil := pTelPerfil	;
  FPerfil := pPerfil;
  FRespMsg1 := pRespMsg1;
  FRespMsg2 := pRespMsg2;
  FWhats := pWhats;
  FChecked := pChecked;
  if Trim(pObs) <> 'Observações do contato' then
    FObs := pObs;
end;

procedure TContato.Check(Value: String);
begin
  FChecked := Trim(Value);
end;

constructor TContato.Create( pMatricula, pNome: string;
                             pAmigos: string = ''; pCidade: string = ''; pEmpresa: string = ''; pTelPerfil: string = '';
                             pPerfil: string = ''; pRespMsg1: string = ''; pRespMsg2: string = ''; pWhats: string = ''; pObs: string = ''; pChecked: string = '');
begin
  inherited Create;
  FMatricula := pMatricula;
  FNome := 	pNome;
  FAmigos := pAmigos;
  FCidade := pCidade;
  FEmpresa := pEmpresa;
  FTelPerfil := pTelPerfil	;
  FPerfil := pPerfil;
  FRespMsg1 := pRespMsg1;
  FRespMsg2 := pRespMsg2;
  FWhats := pWhats;
  FChecked := pChecked;
  if Trim(pObs) <> 'Observações do contato' then
    FObs := pObs;
end;

procedure TfrmPesqFacebook.FormShow(Sender: TObject);
begin
  try
    if FileExists(NOME_ARQ_OBS) then

    mmoObs.Lines.LoadFromFile(NOME_ARQ_OBS);

    FArquivosCarregados := False;
    EmDigitacao := False;
  except
    on E: Exception do
    begin
      ShowMessage(E.Message);
      Abort;
    end;
  end;
end;


procedure TfrmPesqFacebook.FreeContatos;
begin
  for var i := 0 to gridNomes.RowCount - 1 do
    if gridNomes.Rows[i].Objects[0] <> nil then
    begin
      TContato(gridNomes.Rows[i].Objects[0]).Free;
      gridNomes.Rows[i].Objects[0] := nil;
    end;
end;


procedure TfrmPesqFacebook.SalvaArqTodosResultados;
var
  slNomes, slResultados: TStringList;
  Contato: TContato;
begin
  if not FArquivosCarregados then
    Exit;

  slNomes := TStringList.Create;
  slResultados := TStringList.Create;
  try
    for var i := 1 to gridNomes.RowCount - 1 do
    begin
      Contato := TContato(gridNomes.Rows[i].Objects[0]);

      if Contato.FChecked <> '' then
        slResultados.Add( Contato.FMatricula + #9 + Contato.FNome + #9 + Contato.FAmigos + #9 + Contato.FCidade + #9 + Contato.FEmpresa + #9 + Contato.FTelPerfil + #9 +
                Contato.FPerfil + #9 + Contato.FRespMsg1 + #9 + Contato.FRespMsg2 + #9 + Contato.FWhats + #9 + Contato.FObs + #9 + Contato.FChecked);

      slNomes.Add( Contato.FMatricula + #9 + Contato.FNome);
    end;
  finally
    slResultados.SaveToFile(NOME_ARQ_RESULTADOS);
    slNomes.SaveToFile(NOME_ARQ_NOMES);
    slResultados.Free;
    slNomes.Free;
  end;
end;

procedure TfrmPesqFacebook.SalvaArqUmResultado(pContato: TContato);
var
  sl: TStringList;
begin
  sl := TStringList.Create;

  try
    sl.LoadFromFile(NOME_ARQ_RESULTADOS);
    if sl.Count <= FNumeroDeResultadosCarregados then
      SalvaArqTodosResultados
    else
    begin
      if pContato.FChecked <> '' then
        sl.Add( pContato.FMatricula + #9 + pContato.FNome + #9 + pContato.FAmigos + #9 + pContato.FCidade + #9 + pContato.FEmpresa + #9 + pContato.FTelPerfil + #9 +
                pContato.FPerfil + #9 + pContato.FRespMsg1 + #9 + pContato.FRespMsg2 + #9 + pContato.FWhats + #9 + #9 + pContato.FObs + pContato.FChecked);
      sl.SaveToFile(NOME_ARQ_RESULTADOS);
    end;
  finally
    sl.Free;
  end;
end;

{String Grid}

procedure TfrmPesqFacebook.PreencheColunaSit(Linha: integer; pChecked: string);
begin
  case ToChar(pChecked) of
    'M':  SetCell(2, linha, 'não tem');
    'S':  SetCell(2, linha, 'SALVO');
    'X':  SetCell(2, linha, 'SALVO');
  else    SetCell(2, linha, '---');
  end;
end;

procedure TfrmPesqFacebook.AcrescentaLinha(linha: integer);
begin
  with gridNomes do
    if linha > RowCount then
      RowCount := RowCount + 1;
end;

procedure TfrmPesqFacebook.SetContato(linha: integer; contato: TContato);
begin
  gridNomes.Rows[linha].Objects[0] := contato;
end;

function TfrmPesqFacebook.GetSelectedContato: TContato;
begin
  result := TContato(gridNomes.Rows[gridNomes.Row].Objects[0]);
end;

function TfrmPesqFacebook.GetSelectedNome: string;
begin
  result := gridNomes.Cells[1, gridNomes.Row];
end;

procedure TfrmPesqFacebook.SetColunaInSelected(coluna: integer; str: string);
begin
  SetCell(coluna, gridNomes.Row, str);
end;

procedure TfrmPesqFacebook.SetCell(coluna, linha: integer; str: string);
begin
  gridNomes.Cells[coluna, linha] := str;
end;

procedure TfrmPesqFacebook.SetChecked(linha: integer; pChecked: string);
begin
  SetCell(0, linha, '■');
  PreencheColunaSit(linha, pChecked);
end;

procedure TfrmPesqFacebook.SetEmDigitacao(Value: boolean);
begin
  FEmDigitacao :=  Value;

  if FEmDigitacao then
  begin
//    LimpaFormulario;
//    edtMatriculaNome.Text := '   MATRICULA: ' + GetSelectedContato.FMatricula + '       NOME: ' + GetSelectedNome;
//    mmoObs.Clear;

    HabilitaDigitacao;
    pnlEmEdicao.Show;
    btnSalvarResultado.Show;
    btnCancelarEstaPesquisa.Show;
    btnNaoEncontrado.Show;
  end
  else
  begin
//    LimpaFormulario;
//    edtMatriculaNome.Text := '';
    HabilitaDigitacao(False);
    pnlEmEdicao.Hide;
    btnSalvarResultado.Hide;
    btnCancelarEstaPesquisa.Hide;
    btnNaoEncontrado.Hide;
  end;
end;



function EncodeURIComponent(const ASrc: string): UTF8String;
const
  HexMap: UTF8String = '0123456789ABCDEF';

  function IsSafeChar(ch: Integer): Boolean;
  begin
    if (ch >= 48) and (ch <= 57) then Result := True // 0-9
    else if (ch >= 65) and (ch <= 90) then Result := True // A-Z
    else if (ch >= 97) and (ch <= 122) then Result := True // a-z
    else if (ch = 33) then Result := True // !
    else if (ch >= 39) and (ch <= 42) then Result := True // '()*
    else if (ch >= 45) and (ch <= 46) then Result := True // -.
    else if (ch = 95) then Result := True // _
    else if (ch = 126) then Result := True // ~
    else Result := False;
  end;
var
  I, J: Integer;
  ASrcUTF8: UTF8String;
begin
  Result := '';    {Do not Localize}

  ASrcUTF8 := UTF8Encode(ASrc);
  // UTF8Encode call not strictly necessary but
  // prevents implicit conversion warning

  I := 1; J := 1;
  SetLength(Result, Length(ASrcUTF8) * 3); // space to %xx encode every byte
  while I <= Length(ASrcUTF8) do
  begin
    if IsSafeChar(Ord(ASrcUTF8[I])) then
    begin
      Result[J] := ASrcUTF8[I];
      Inc(J);
    end
    else
    begin
      Result[J] := '%';
      Result[J+1] := HexMap[(Ord(ASrcUTF8[I]) shr 4) + 1];
      Result[J+2] := HexMap[(Ord(ASrcUTF8[I]) and 15) + 1];
      Inc(J,3);
    end;
    Inc(I);
  end;

  SetLength(Result, J-1);
end;


procedure TfrmPesqFacebook.btnCancelarEstaPesquisaClick(Sender: TObject);
begin
  EmDigitacao := False;
end;

procedure TfrmPesqFacebook.btnCarregarArquivoClick(Sender: TObject);
begin
  CarregarLista;
  CarregaResultados;
  FArquivosCarregados := True;
  EmDigitacao := False;
end;

procedure TfrmPesqFacebook.btnCarregarDaSelecaoClick(Sender: TObject);
begin
  CarregaSelecao;
end;

procedure TfrmPesqFacebook.btnCopiarClick(Sender: TObject);
begin
  Clipboard.AsText := GetSelectedNome;
end;

procedure TfrmPesqFacebook.btnNaoEncontradoClick(Sender: TObject);
begin
  EmDigitacao := False;
  SetColunaInSelected(0, '■');
  GetSelectedContato.Check('S');
end;

procedure TfrmPesqFacebook.btnSalvarResultadoClick(Sender: TObject);
const
  LINK = 'https://www.facebook.com/';
begin
  {CRITICA}
  if rgCidade.ItemIndex = -1 then
    raise ECritDados.Create('Obrigatório responder "2) Cidade"');

  if Trim(edtPerfil.Text) = '' then
    raise ECritDados.Create('Obrigatório informar "5) Perfil no Facebook"');

  if LeftStr(Trim(edtPerfil.Text), Length(LINK)) <> LINK then
    raise ECritDados.Create('"5) Perfil no Facebook" deve iniciar com "' + LINK + '"');

  GetSelectedContato.Atualiza(edtAmigo.Text, IntToStr(rgCidade.ItemIndex), edtEmpresa.Text, edtTelPerfil.Text, edtPerfil.Text,
    '', '', '', mmoObsContato.Text, 'S');

  SetChecked(gridNomes.Row, 'S');
  SalvaArqUmResultado(GetSelectedContato);
{
  if DM.LocateMatricula(StrToIntDef(GetSelectedContato.FMatricula, 999999999)) then
  begin
    DM.CloneContatos.Edit;
    DM.CloneContatos.FieldByName('facebook').AsString := GetSelectedContato.FPerfil;
    DM.CloneContatos.Post;
  end
  else
    ShowMessage(GetSelectedContato.FMatricula + #13#10'<<< matricula não encontrada >>>');           }

  EmDigitacao := False;
end;

procedure TfrmPesqFacebook.CarregaResultados;
var
  CSV: TExtrato;
  Matricula: string;
  Contato: TContato;
  i: integer;
begin
  CSV := TExtrato.Create(Self, NOME_ARQ_RESULTADOS, False);
  try
    FCarregando := True;

    while not CSV.Avanca do
    begin
      Matricula := CSV.Coluna(1);

      for i := gridNomes.RowCount - 1 downto 1 do
      begin
        Contato := TContato(gridNomes.Rows[i].Objects[0]);
        if Contato.FMatricula = Matricula then
        begin
          Contato.Atualiza(CSV.Coluna(3), CSV.Coluna(4), CSV.Coluna(5), CSV.Coluna(6), CSV.Coluna(7), CSV.Coluna(8), CSV.Coluna(9), CSV.Coluna(10), CSV.Coluna(11), CSV.Coluna(12));
          SetChecked(i, Contato.FChecked);
          Break;
        end;

        FNumeroDeResultadosCarregados := CSV.Current;
      end;

      if i = -1 then
        mmoObs.Lines.Add(Matricula + 'não encontrado na lista');
    end;
  finally
    FCarregando := False;
    CSV.Free;
  end;
end;

procedure TfrmPesqFacebook.CarregarLista;
var
  CSV: TExtrato;
  Nome, Matricula: string;
  linha: integer;
begin
    if not FileExists(NOME_ARQ_NOMES) then
      raise Exception.Create('Não encontrado o arquivo "' + NOME_ARQ_NOMES + '"');

    if not FileExists(NOME_ARQ_RESULTADOS) then
      raise Exception.Create('Não encontrado o arquivo "' + NOME_ARQ_RESULTADOS + '"');

  FreeContatos;

  CSV := TExtrato.Create(Self, NOME_ARQ_NOMES, False);
  linha := 0;
  SetCell(0, linha, '□');
  SetCell(1, linha, 'Nome');
  SetCell(2, linha, 'Perfil');

  try
    FCarregando := True;
    while not CSV.Avanca do
    begin
      Matricula := CSV.Coluna(1);
      Nome := CSV.Coluna(2);
      inc(linha);
      AcrescentaLinha(linha);
      SetCell(0, linha, '□');
      SetCell(1, linha, Nome);
      SetContato(linha, TContato.Create(Matricula, Nome));
    end;
  finally
    FCarregando := False;
    CSV.Free;
  end;
end;

procedure TfrmPesqFacebook.CarregaSelecao;
var
  Nome, Matricula: string;
  linha: integer;
begin
  FreeContatos;
  linha := 0;
  SetCell(0, 0, '□');
  SetCell(1, 0, 'Nome');
  SetCell(2, 0, 'Perfil');

  try
    FCarregando := True;
    DM.nxtblContribuintes.DisableControls;
    DM.nxtblContribuintes.First;

    while not DM.nxtblContribuintes.Eof do
    begin
      Matricula := DM.nxtblContribuintes.FieldByName('matricula').AsString;
      Nome :=      DM.nxtblContribuintes.FieldByName('nome').AsString;
      inc(linha);
      AcrescentaLinha(linha);
      SetCell(0, linha, '□');
      SetCell(1, linha, Nome);
      SetContato(linha, TContato.Create(Matricula, Nome));
      DM.nxtblContribuintes.Next;
    end;

    FArquivosCarregados := True;
  finally
    FCarregando := False;
  end;
end;


procedure TfrmPesqFacebook.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  SalvaArqTodosResultados;
  mmoObs.Lines.SaveToFile(NOME_ARQ_OBS);
  FreeContatos;
end;

procedure TfrmPesqFacebook.FormCloseQuery(Sender: TObject;  var CanClose: Boolean);
begin
  CanClose := not EmDigitacao;
  if not CanClose then
    ShowMessage('Há uma ficha em digitação. Salve ou cancele antes de fechar o aplicativo.');
end;

procedure TfrmPesqFacebook.FormCreate(Sender: TObject);
begin
  Application.HintShortPause := 10;
  Application.HintPause := 10;
  Application.HintHidePause := 10000;

  rbApenasCopiar.Hint :=
    'AÇÃO DO DUPLO-CLIQUE NUM NOME ABAIXO'#13#10#13#10 +
    'Copiar link de pesquisa no Facebook para área de transferência.'#13#10 +
    'Cole (Ctrl-V) na barra de endereço do navegador.'#13#10#13#10 +
    'Para copiar só o nome do sócio, use o botão acima do formulário à direita.';

  rbIrParaPesq.Hint :=
    'AÇÃO DO DUPLO-CLIQUE NUM NOME ABAIXO'#13#10#13#10 +
    'Automaticamente vai para pesquisa no Facebook.'#13#10#13#10 +
    'Para copiar só o nome do sócio, use o botão acima do formulário à direita.';
end;

procedure TfrmPesqFacebook.HabilitaDigitacao(pHabilitar: Boolean);
begin
  pnlResultados.Enabled := pHabilitar;
  if pnlResultados.Enabled then
    pnlResultados.Color := clBtnFace
  else
    pnlResultados.Color := clBtnFace;
end;

procedure TfrmPesqFacebook.LimpaFormulario;
begin
  edtMatriculaNome.Clear;
  edtAmigo.Clear;
  rgCidade.ItemIndex := -1;
  edtEmpresa.Clear;
  edtTelPerfil.Clear;
  edtPerfil.Clear;
  mmoObsContato.Text := 'Observações do contato';
end;

procedure TfrmPesqFacebook.gridNomesClick(Sender: TObject);
var
  Contato: TContato;
begin
  LimpaFormulario;
  Contato := GetSelectedContato;
  edtMatriculaNome.Text := 'MATRICULA: ' + Contato.FMatricula + ' - ' +  GetSelectedNome;
  edtAmigo.Text := Contato.FAmigos;
  rgCidade.ItemIndex := StrToIntDef(Contato.FCidade, -1);
  edtEmpresa.Text := Contato.FCidade;
  edtTelPerfil.Text := Contato.FTelPerfil;
  edtPerfil.Text := Contato.FPerfil;
  mmoObsContato.Text := Contato.FObs;
  gridNomes.Invalidate;
end;



procedure TfrmPesqFacebook.mmoObsContatoEnter(Sender: TObject);
begin
  if (mmoObsContato.Text) = 'Observações do contato' then
    mmoObsContato.Clear;
end;


procedure TfrmPesqFacebook.pnlLinkFormulárioClick(Sender: TObject);
var
  URL: string;
begin
  URL := 'https://forms.gle/di1sc6fmKYNfwecdA';
  ShellExecute(self.WindowHandle,'open',PChar(URL),nil,nil, SW_SHOWNORMAL);
end;


end.
