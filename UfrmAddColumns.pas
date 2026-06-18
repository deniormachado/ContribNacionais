unit UfrmAddColumns;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics, Datasnap.DBClient, Data.DB,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls;

type
  TfrmAddColumns = class(TForm)
    btnAddColumns: TButton;
    procedure btnAddColumnsClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmAddColumns: TfrmAddColumns;

implementation

uses
  UDM;

{$R *.dfm}

procedure TfrmAddColumns.FormCreate(Sender: TObject);
begin
  DM.cdsContatos.LoadFromFile('contatos.cds');
end;


procedure TfrmAddColumns.btnAddColumnsClick(Sender: TObject);
var
  cds: TClientDataSet;
  iVERField: TIntegerField;
begin
  try
    DM.cdsContatos.Fields.CheckFieldName('ValorPago');
  except
    ShowMessage('Coluna já foi incluída');
    Application.Terminate;
    Exit;
  end;

  DM.cdsContatos.SaveToFile(FormatDateTime('yyyymmdd_hhss_', Now) + 'contatos.cds');

  DM.cdsContatos.DisableConstraints;
  DM.cdsContatos.DisableControls;

  cds := TClientDataSet.Create(nil);
  try
    cds.Data := DM.cdsContatos.Data;
    DM.cdsContatos.Close;
    DM.cdsContatos.FieldDefs := cds.FieldDefs;

    iVERField := TIntegerField.Create(DM.cdsContatos);
    iVERField.FieldName := 'ValorPago';
    iVERField.DisplayLabel := 'ValorPago';
    iVERField.Name := 'iValorPagoField';
    iVERField.DataSet := DM.cdsContatos;
    DM.cdsContatos.FieldDefs.Add('ValorPago', ftInteger);
    DM.cdsContatos.CreateDataSet;

    cds.First;
    while not cds.Eof do
    begin
      DM.cdsContatos.Append;
      DM.cdsContatos.CopyFields(cds);

      if not DM.cdsContatos.FieldByName('DtPago').IsNUll then
        DM.cdsContatos.FieldByName('ValorPago').AsInteger :=
          (   DM.cdsContatos.FieldByName('AgendasEntregues').AsInteger
            + DM.cdsContatos.FieldByName('CadernosEntregues').AsInteger) * 35;

      DM.cdsContatos.Post;
      cds.Next;
    end;

    DM.cdsContatos.SaveToFile('contatos.cds');
    ShowMessage('Pronto');
  finally
    cds.Free;
  end;
end;


end.
