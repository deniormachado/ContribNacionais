unit UfrmConfirmaContato;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes,
  Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls;

type
  TfrmConfirmaContato = class(TForm)
    pnlTop: TPanel;
    lblTitulo: TLabel;
    lblTelefone: TLabel;
    lblNome: TLabel;
    pnlPesquisa: TPanel;
    rgTipoPesquisa: TRadioGroup;
    btnPesquisar: TButton;
    edtPesquisa: TEdit;
    lblInfoPesquisa: TLabel;
    pnlBottom: TPanel;
    btnProsseguir: TButton;
    btnCancelar: TButton;
    Bevel1: TBevel;
    procedure FormCreate(Sender: TObject);
    procedure btnPesquisarClick(Sender: TObject);
    procedure btnProsseguirClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure rgTipoPesquisaClick(Sender: TObject);
  private
    FTelefone: string;
    FNome: string;
    FOnPesquisar: TProc<string>;
    procedure AtualizarInfoPesquisa;
  public
    property Telefone: string read FTelefone write FTelefone;
    property Nome: string read FNome write FNome;
    property OnPesquisar: TProc<string> read FOnPesquisar write FOnPesquisar;
    procedure ConfigurarContato(const pTelefone, pNome: string);
  end;

var
  frmConfirmaContato: TfrmConfirmaContato;

implementation

{$R *.dfm}

procedure TfrmConfirmaContato.FormCreate(Sender: TObject);
begin
  rgTipoPesquisa.ItemIndex := 1;  // padrão: últimos 8 dígitos
  AtualizarInfoPesquisa;
  btnProsseguir.Enabled := False;  // habilitado só após pesquisar
end;

procedure TfrmConfirmaContato.ConfigurarContato(const pTelefone, pNome: string);
begin
  FTelefone := pTelefone;
  FNome := pNome;
  
  lblTelefone.Caption := 'Telefone: ' + pTelefone;
  lblNome.Caption := 'Nome: ' + pNome;
  
  AtualizarInfoPesquisa;
end;

procedure TfrmConfirmaContato.AtualizarInfoPesquisa;
var
  TextoPesquisa: string;
begin
  case rgTipoPesquisa.ItemIndex of
    0: // Últimos 9 dígitos
    begin
      if Length(FTelefone) >= 9 then
        TextoPesquisa := Copy(FTelefone, Length(FTelefone) - 8, 9)
      else
        TextoPesquisa := FTelefone;
      lblInfoPesquisa.Caption := 'Pesquisará: ' + TextoPesquisa;
      edtPesquisa.Text := TextoPesquisa;
    end;
    
    1: // Últimos 8 dígitos
    begin
      if Length(FTelefone) >= 8 then
        TextoPesquisa := Copy(FTelefone, Length(FTelefone) - 7, 8)
      else
        TextoPesquisa := FTelefone;
      lblInfoPesquisa.Caption := 'Pesquisará: ' + TextoPesquisa;
      edtPesquisa.Text := TextoPesquisa;
    end;
    
    2: // Nome
    begin
      TextoPesquisa := FNome;
      lblInfoPesquisa.Caption := 'Pesquisará: ' + TextoPesquisa;
      edtPesquisa.Text := TextoPesquisa;
    end;
    
    3: // Personalizado
    begin
      lblInfoPesquisa.Caption := 'Digite o termo de pesquisa:';
      edtPesquisa.Text := '';
      edtPesquisa.SetFocus;
    end;
  end;
  
  edtPesquisa.Enabled := (rgTipoPesquisa.ItemIndex = 3);
end;

procedure TfrmConfirmaContato.rgTipoPesquisaClick(Sender: TObject);
begin
  AtualizarInfoPesquisa;
end;

procedure TfrmConfirmaContato.btnPesquisarClick(Sender: TObject);
var
  TermoPesquisa: string;
begin
  TermoPesquisa := Trim(edtPesquisa.Text);
  
  if TermoPesquisa = '' then
  begin
    ShowMessage('Termo de pesquisa vazio!');
    Exit;
  end;
  
  if Assigned(FOnPesquisar) then
  begin
    FOnPesquisar(TermoPesquisa);
    // Habilita Prosseguir após a pesquisa abrir o 1º resultado
    btnProsseguir.Enabled := True;
    btnProsseguir.SetFocus;
  end;
end;

procedure TfrmConfirmaContato.btnProsseguirClick(Sender: TObject);
begin
  ModalResult := mrOk;
end;

procedure TfrmConfirmaContato.btnCancelarClick(Sender: TObject);
begin
  ModalResult := mrCancel;
end;

end.