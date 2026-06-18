unit UfrmFind;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics, Data.DB, nxdb,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.DBgrids, Datasnap.DBClient,
  Vcl.ExtCtrls, Vcl.DBCtrls, Vcl.Buttons;

type
  TfrmFind = class(TForm)
    edtProcurado: TEdit;
    btnProcura: TButton;
    btnFechar: TButton;
    cmbCampo: TComboBox;
    btnEditar: TButton;
    DBNavigator1: TDBNavigator;
    procedure btnProcuraClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure btnFecharClick(Sender: TObject);
    procedure FormKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnEditarClick(Sender: TObject);
  private
    { Private declarations }
    FCampo: string;
    FnxTable: TnxTable;
  public
    { Public declarations }
    procedure Find(pCds: TnxTable; pCampo: string; pTexto: string = '');
  end;

var
  frmFind: TfrmFind;

implementation

uses
  funcoes, UDM, UfrmEdit;

{$R *.dfm}

procedure TfrmFind.btnProcuraClick(Sender: TObject);
var
  Texto: string;
  CampoPesquisado: TField;
begin
  Texto := Trim(edtProcurado.Text);
  if Texto = '' then
    raise Exception.Create('Digite um nome para buscar.');

  CampoPesquisado := FnxTable.FieldByName('Nome');

  if not Assigned(CampoPesquisado) then
    raise Exception.Create('Campo "Nome" não encontrado na tabela.');

  FnxTable.IndexFieldNames := CampoPesquisado.FieldName;
  FnxTable.DisableControls;
  FnxTable.First;

  try
    while not FnxTable.Eof do
    begin
      if AnsiUpperCase(CampoPesquisado.AsString) >= AnsiUpperCase(Texto) then
        Break;

      FnxTable.Next;
    end;
  finally
    if FnxTable.Eof then
      FnxTable.First;

    FnxTable.EnableControls;
  end;
end;


procedure TfrmFind.Find(pCds: TnxTable; pCampo: string; pTexto: string = '');
begin
  FnxTable := pCds;
  FCampo := pCampo;
  edtProcurado.Text := pTexto;
  cmbCampo.Text := pCampo;
  if pTexto <> '' then
    btnProcuraClick(nil);
  ShowModal;
end;

procedure TfrmFind.FormActivate(Sender: TObject);
begin
  edtProcurado.SetFocus;
  edtProcurado.SelectAll;
end;


procedure TfrmFind.FormKeyUp(Sender: TObject; var Key: Word;   Shift: TShiftState);
begin
  if Key = VK_ESCAPE then
    Close;

  if Key = VK_RETURN then
    btnProcuraClick(Self);
end;


procedure TfrmFind.btnEditarClick(Sender: TObject);
begin
  DM.nxtblContribuintes.Edit;
  frmEdit.ShowModal;

  frmEdit.ModalResult := mrClose;
  Close;
  frmEdit.ModalResult := mrClose;
end;

procedure TfrmFind.btnFecharClick(Sender: TObject);
begin
  Close;
end;


end.
