unit UfrmColunas;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.CheckLst;

type
  TfrmColunas = class(TForm)
    chkLstBox: TCheckListBox;
    btnAplicar: TButton;
    procedure FormCreate(Sender: TObject);
    procedure btnAplicarClick(Sender: TObject);
  private
    { Private declarations }
    function GetIndex(Item: string): integer;
  public
    { Public declarations }
    procedure SetItem(Item: string; Ativo: boolean);
    procedure MarcaColuna(Item: string);
    procedure DesmarcaTodas;
    procedure DesmarcaColuna(Item: string);
    function Checked(Item: string): boolean;
  end;

var
  frmColunas: TfrmColunas;

implementation

uses
  UDM, Unit1;

{$R *.dfm}

{ TfrmColunas }


procedure TfrmColunas.btnAplicarClick(Sender: TObject);
begin
  Close;
end;

function TfrmColunas.Checked(Item: string): boolean;
var
  i: integer;
begin
  i := GetIndex(Item);
  if i >= 0 then
    result := chkLstBox.Checked[i]
  else
    result := False;
end;

procedure TfrmColunas.DesmarcaColuna(Item: string);
begin
  SetItem(Item, False);
end;

procedure TfrmColunas.DesmarcaTodas;
begin
  for var i := 0 to chkLstBox.Items.Count -1 do
    chkLstBox.Checked[i] := False;
end;

procedure TfrmColunas.FormCreate(Sender: TObject);
var
  i: integer;
begin
  chkLstBox.Clear;

  for i := 0 to Form1.dbgrdSocios.Columns.Count - 1 do
  begin
    chkLstBox.Items.Add(Form1.dbgrdSocios.Columns[i].FieldName);
    chkLstBox.Checked[i] := Form1.dbgrdSocios.Columns[i].Visible;
  end;
end;

function TfrmColunas.GetIndex(Item: string): integer;
var
  i: integer;
begin
  result := -1;

  for i := 0 to chkLstBox.Items.Count - 1 do
  begin
    if AnsiUpperCase(Item) = AnsiUpperCase(chkLstBox.Items[i]) then
    begin
      result := i;
      Break;
    end;
  end;
end;

procedure TfrmColunas.MarcaColuna(Item: string);
begin
  SetItem(Item, True);
end;

procedure TfrmColunas.SetItem(Item: string; Ativo: boolean);
var
  ind: integer;
begin
  // 'Item' aqui é o FieldName, então GetIndex funciona como esperado para encontrar o índice
  ind := GetIndex(Item);
  if Ind >= 0 then
    chkLstBox.Checked[ind] := Ativo;
end;


end.
