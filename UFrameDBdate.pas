unit UFrameDBdate;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes,  funcoes,
  Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ComCtrls, Data.DB, System.DateUtils,
  Vcl.ExtCtrls, Vcl.StdCtrls, Vcl.Buttons, Vcl.Mask, Vcl.DBCtrls ;

type
  THackDTP = class(TDateTimePicker)
    public
      property Text;
  end;

  TFrameDBdate = class(TFrame)
    DateTimePicker1: TDateTimePicker;
    pnNull: TPanel;
    btnApaga: TSpeedButton;
    dbedt: TDBEdit;
    procedure DateTimePicker1Change(Sender: TObject);
    procedure DateTimePicker1Exit(Sender: TObject);
    procedure dbedtChange(Sender: TObject);
    procedure btnApagaClick(Sender: TObject);
    procedure dbedtExit(Sender: TObject);
  private
    { Private declarations }
    FDisableEvents: boolean;
    procedure SetEdit;
    procedure SetDatePicker;
    procedure SetDataFieldFromDatePicker;
    procedure SetDataFieldFromEdit;
  public
    { Public declarations }
    procedure Initialize(pEnabled: Boolean = True);
    procedure Refresh;
    function GetHora: TDateTime;
  end;

implementation

{$R *.dfm}


const
  MASCARA = ''; // '  /  /       :  ';


procedure TFrameDBdate.Initialize(pEnabled: Boolean = True);
begin
  FDisableEvents := True;

  try
    SetEdit;
    SetDatePicker;
    dbedt.Enabled := pEnabled;
    DateTimePicker1.Enabled := pEnabled;
    btnApaga.Enabled := pEnabled;
  finally
    FDisableEvents := False;
  end;
end;

procedure TFrameDBdate.SetEdit;
begin
  FDisableEvents := True;

  try
    if dbedt.Field.Value = Null then
      dbedt.Text := MASCARA
    else
      dbedt.Text := FormatDateTime('dd/mm/yyyy', dbedt.Field.AsDateTime);
  finally
    FDisableEvents := False;
  end;
end;

procedure TFrameDBdate.SetDataFieldFromEdit;
begin
  if SoNumeros(dbedt.Text) = '' then
    dbedt.Field.Value := Null
  else
    dbedt.Field.AsDateTime := StrToDateTime(dbedt.Text);
end;

procedure TFrameDBdate.Refresh;
begin
  FDisableEvents := False;

  try
    SetEdit;
    SetDatePicker;
  finally
    FDisableEvents := False;
  end;
end;

procedure TFrameDBdate.dbedtChange(Sender: TObject);
begin
  if not FDisableEvents then
  begin
    FDisableEvents := True;
    try
      dbedt.SelStart := Length(dbedt.Text);
    finally
      FDisableEvents := False;
    end;
  end;
end;

procedure TFrameDBdate.dbedtExit(Sender: TObject);
begin
  if not FDisableEvents then
  begin
    FDisableEvents := True;
    try
      SetDataFieldFromEdit;
      SetDatePicker;
    finally
      FDisableEvents := False;
    end;
  end;
end;

function TFrameDBdate.GetHora: TDateTime;
begin
  Result := Frac(StrToDateTime(THackDTP(DateTimePicker1).Text));
end;

procedure TFrameDBdate.btnApagaClick(Sender: TObject);
begin
  FDisableEvents := True;

  try
    dbedt.Field.Value := Null;
    SetEdit;
    SetDatePicker;
  finally
    FDisableEvents := False;
  end;
end;


{D A T E P I C K E R
}
procedure TFrameDBdate.SetDatePicker;
begin
  FDisableEvents := True;

  try
    DateTimePicker1.DateTime := Now;

    if not dbedt.Field.IsNUll then
      DateTimePicker1.DateTime := dbedt.Field.AsDateTime;
  finally
    FDisableEvents := False;
  end;
end;

procedure TFrameDBdate.DateTimePicker1Change(Sender: TObject);
begin
  SetDataFieldFromDatePicker;
  SetEdit;
end;

procedure TFrameDBdate.SetDataFieldFromDatePicker;
begin
  if Trunc(DateTimePicker1.Date) = 0 then
    dbedt.Field.Value := Null
  else
    dbedt.Field.AsDateTime := DateTimePicker1.DateTime;
end;

procedure TFrameDBdate.DateTimePicker1Exit(Sender: TObject);
begin
  FDisableEvents := True;

  try
    SetDataFieldFromDatePicker;
    SetEdit;
  finally
    FDisableEvents := False;
  end;
end;


end.
