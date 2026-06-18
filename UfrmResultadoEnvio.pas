unit UfrmResultadoEnvio;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Buttons, UGlobal;

type
  TfrmResultadoEnvio = class(TForm)
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    BitBtn3: TBitBtn;
    BitBtn4: TBitBtn;
    BitBtn5: TBitBtn;
    procedure BitBtn5Click(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure BitBtn4Click(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    Acao: TMonitora;
    Descricao: string;
  end;

var
  frmResultadoEnvio: TfrmResultadoEnvio;

implementation

{$R *.dfm}



// BitBtn1 — Enviado OK (monSeguir — sem mudança)
procedure TfrmResultadoEnvio.BitBtn1Click(Sender: TObject);
begin
  Acao      := monSeguir;
  Descricao := 'Enviado OK';   // ← NOVO
  Close;
end;

// BitBtn2 — Cancelar (era monFalha genérico)
procedure TfrmResultadoEnvio.BitBtn2Click(Sender: TObject);
begin
  Acao      := monFalha;
  Descricao := 'Cancelado pelo operador';  // ← NOVO (antes indistinguível de BitBtn3)
  Close;
end;

// BitBtn3 — Falha 8 dígitos (era monFalha genérico)
procedure TfrmResultadoEnvio.BitBtn3Click(Sender: TObject);
begin
  Acao      := monFalha;
  Descricao := 'Falha - 8 dígitos';  // ← NOVO
  Close;
end;

// BitBtn4 — Falha 9 dígitos (sem mudança no Acao)
procedure TfrmResultadoEnvio.BitBtn4Click(Sender: TObject);
begin
  Acao      := monTentar9digitos;
  Descricao := 'Falha - 9 dígitos';  // ← NOVO
  Close;
end;

// BitBtn5 — Parar (sem mudança no Acao)
procedure TfrmResultadoEnvio.BitBtn5Click(Sender: TObject);
begin
  Acao      := monParar;
  Descricao := 'Envio interrompido';  // ← NOVO
  Close;
end;
end.
