unit UfrmTxtWhats;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics, Clipbrd,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ComCtrls;

type
  TfrmTxtWhats = class(TForm)
    reTxtWhats: TRichEdit;
    btnDescartar: TButton;
    btnSalvarFechar: TButton;
    dlgOpenMsgWhats: TOpenDialog;
    procedure FormShow(Sender: TObject);
    procedure btnDescartarClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure btnSalvarFecharClick(Sender: TObject);
  private
    { Private declarations }
    PodeFechar: boolean;
    procedure FormatarNegritoAsteriscos(RichEdit: TRichEdit);
  public
    { Public declarations }
  end;

var
  frmTxtWhats: TfrmTxtWhats;

implementation

{$R *.dfm}

uses UDM;

procedure TfrmTxtWhats.btnDescartarClick(Sender: TObject);
begin
  PodeFechar := True;
  Close;
end;

procedure TfrmTxtWhats.btnSalvarFecharClick(Sender: TObject);
var
  sl: TStringlist;
begin
  sl := TStringlist.Create;

  try
    sl.Text := reTxtWhats.Text;
    sl.SaveToFile(dlgOpenMsgWhats.FileName, TUTF8Encoding.UTF8);
    DM.TextoWhats := Trim(sl.Text);
  finally
    sl.Free;
  end;

  PodeFechar := True;
  Close;
end;

procedure TfrmTxtWhats.FormatarNegritoAsteriscos(RichEdit: TRichEdit);
var
  Cursor, PosInicio, PosFim: Integer;
begin
  RichEdit.SelAttributes.Style := []; // Limpa a formatação anterior

  Cursor := -1;
  RichEdit.SelStart := 0;

  while Cursor < Length(RichEdit.Text) do
  begin
    inc(Cursor);
    RichEdit.SelStart := Cursor;
    RichEdit.SelLength := 1;

    if RichEdit.SelText = '*' then
    begin
      inc(Cursor);
      PosInicio := Cursor;
      RichEdit.SelStart := Cursor;
      RichEdit.SelLength := 1;

      while (Cursor < Length(RichEdit.Text)) and (RichEdit.SelText <> '*') do
      begin
        Inc(Cursor);
        RichEdit.SelStart := Cursor;
        RichEdit.SelLength := 1;
      end;

      if RichEdit.SelText = '*' then
      begin
        PosFim := Cursor - 1;

        // Correção crucial: Cálculo correto do SelLength
        RichEdit.SelStart := PosInicio;
        RichEdit.SelLength := PosFim - PosInicio + 1; // Tamanho *sem* os asteriscos

        RichEdit.SelAttributes.Style := [fsBold];

        Cursor := PosFim + 10;
        RichEdit.SelStart := 0; // Limpa a seleção
        RichEdit.SelLength := 0;
      end;
    end;
  end;
end;


procedure TfrmTxtWhats.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  CanClose := PodeFechar;
  if not PodeFechar then
    ShowMessage('Use os botões para encerrar.');
end;

procedure TfrmTxtWhats.FormShow(Sender: TObject);
var
  sl: TStringlist;
begin
  if not dlgOpenMsgWhats.Execute then
    Exit;

  sl := TStringList.Create;
  try
    sl.LoadFromFile(dlgOpenMsgWhats.FileName, TUTF8Encoding.UTF8);
    DM.TextoWhats := Trim(sl.Text);
    reTxtWhats.Text := DM.TextoWhats;
    FormatarNegritoAsteriscos(reTxtWhats);
  finally
    sl.Free;
  end;
end;

end.
