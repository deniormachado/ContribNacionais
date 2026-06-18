unit UfrmCorrecoesNomes;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics, System.StrUtils,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls, Vcl.Buttons,  UExtrato;


type
  TfrmCorrecoesNomes = class(TForm)
    pnlCad: TPanel;
    pnlLista: TPanel;
    edtLinha: TEdit;
    edtNome: TEdit;
    edtRow: TEdit;
    edtNomeAlt: TEdit;
    lbl1: TLabel;
    lbl2: TLabel;
    btnPassarParaBaixo: TBitBtn;
    btnProximo: TBitBtn;
    btnGrava: TBitBtn;
    btnFechar: TBitBtn;
    dlgOpen: TOpenDialog;
    btnVolta: TBitBtn;
    procedure FormShow(Sender: TObject);
    procedure btnFecharClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnPassarParaBaixoClick(Sender: TObject);
    procedure btnGravaClick(Sender: TObject);
    procedure btnProximoClick(Sender: TObject);
    procedure btnRecuaClick(Sender: TObject);
  private
    { Private declarations }
    CSV: TExtrato;
    procedure ProxItemLista;
    procedure Limpa;
  public
    { Public declarations }
  end;

var
  frmCorrecoesNomes: TfrmCorrecoesNomes;

implementation

uses
  UDM, funcoes;


{$R *.dfm}

procedure TfrmCorrecoesNomes.FormShow(Sender: TObject);
begin
  if not dlgOpen.Execute then
  begin
    Close;
    Exit;
  end;

  CSV := TExtrato.Create(Self, dlgOpen.FileName, True);
  DM.cdsSociosCxs.DisableControls;
  DM.cdsSociosCxs.Filtered := False;
  ProxItemLista;
end;


procedure TfrmCorrecoesNomes.Limpa;
begin
  edtRow.Clear;
  edtLinha.Clear;
  edtNome.Clear;
  edtNomeAlt.Clear;
  btnGrava.Enabled := False;
  edtNome.Font.Color := clBlack;
end;


procedure TfrmCorrecoesNomes.ProxItemLista;
var
  Nome, Fonetica: string;
  Matricula: Integer;

  function Up(str: string): string;
  begin
    Result := AnsiUpperCase(Trim(str));
  end;

  function Campo(NomeCampo: string): string;
  begin
    result := Trim(DM.cdsSociosCxs.FieldByName(NomeCampo).AsString) + ' ';
  end;
begin
  Limpa;

  while not CSV.EOT do
  begin
    repeat
      CSV.Avanca;
      if CSV.EOT then
        Exit;
    until (Trim(CSV.Coluna(1)) <> '');

//    Matricula := StrToIntDef(CSV.Coluna(3), -1);
    Nome := CSV.Coluna(1);
    Fonetica := DM.Fonetica(Nome);
    if DM.cdsSociosCxs.FindKey([Fonetica]) then
      if Up(DM.cdsSociosCxs.FieldByName('Nome').AsString) <> Up(Nome) then
      begin
        edtNomeAlt.Text := DM.cdsSociosCxs.FieldByName('Nome').AsString;
        edtRow.Text := Campo('matricula') + Campo('Cod_Empresa') + Campo('NomeEmpresa') + Campo('Reserva');
        edtNome.Text := Nome;
        edtLinha.Text := CSV.Linha + ' - ' + Fonetica;
        btnGrava.Enabled := True;
        Break;
      end;
  end;
end;


procedure TfrmCorrecoesNomes.btnPassarParaBaixoClick(Sender: TObject);
begin
  edtNome.Text := edtNomeAlt.Text;
  edtNome.Font.Color := clRed;
end;


procedure TfrmCorrecoesNomes.btnProximoClick(Sender: TObject);
begin
  ProxItemLista;
end;

procedure TfrmCorrecoesNomes.btnRecuaClick(Sender: TObject);
var
  Nome, Fonetica: string;
//  Matricula: Integer;

  function Up(str: string): string;
  begin
    Result := AnsiUpperCase(Trim(str));
  end;

  function Campo(NomeCampo: string): string;
  begin
    result := Trim(DM.cdsSociosCxs.FieldByName(NomeCampo).AsString) + ' ';
  end;

begin
  while CSV.Current > 1 do
  begin
    repeat
      CSV.Avanca(-1);
      if CSV.Current < 2 then
        Exit;
    until (Trim(CSV.Coluna(1)) <> '');

//    Matricula := StrToIntDef(CSV.Coluna(3), -1);
    Nome := CSV.Coluna(1);
    Fonetica := DM.Fonetica(Nome);
    if DM.cdsSociosCxs.FindKey([Fonetica]) then
      if Up(DM.cdsSociosCxs.FieldByName('Nome').AsString) <> Up(Nome) then
      begin
        edtNomeAlt.Text := DM.cdsSociosCxs.FieldByName('Nome').AsString;
        edtRow.Text := Campo('matricula') + Campo('Cod_Empresa') + Campo('NomeEmpresa') + Campo('Reserva');
        edtNome.Text := Nome;
        edtLinha.Text := CSV.Linha + ' - ' + Fonetica;
        btnGrava.Enabled := True;
        Break;
      end;
  end;
end;

procedure TfrmCorrecoesNomes.btnGravaClick(Sender: TObject);
begin
  with DM.cdsSociosCxs do
  begin
    Edit;
    FieldByName('nome').AsString :=Trim(edtNomeAlt.Text);
    Post;
  end;

  ProxItemLista;
end;



procedure TfrmCorrecoesNomes.btnFecharClick(Sender: TObject);
begin
  DM.SaveSocios(True);
  Close;
end;

procedure TfrmCorrecoesNomes.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  CSV.Free;
end;

end.
