unit UfrmTotais;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ComCtrls;

type
  TfrmTotais = class(TForm)
    lvTotais: TListView;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmTotais: TfrmTotais;

implementation

{$R *.dfm}

uses UDM;

end.
