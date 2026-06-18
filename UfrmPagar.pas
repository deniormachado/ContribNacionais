unit UfrmPagar;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics, System.DateUtils,
  System.UITypes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls;

type
  TfrmPagar = class(TForm)
    rbMesAnterior: TRadioButton;
    rbMesAtual: TRadioButton;
    rbOutroMes: TRadioButton;
    cmbMeses: TComboBox;
    lblNomeContribuinte: TLabel;
    lblPagar: TLabel;
    edtValor: TEdit;
    lblValor: TLabel;
    btnCancelar: TButton;
    btnOK: TButton;
    procedure FormShow(Sender: TObject);
    procedure btnOKClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure edtValorEnter(Sender: TObject);
  private
    { Private declarations }
    PagamentoEfetuado: boolean;
  public
    { Public declarations }
  end;

var
  frmPagar: TfrmPagar;

implementation

uses
  UDM;

{$R *.dfm}





procedure TfrmPagar.FormShow(Sender: TObject);
var
  i: Integer;
  DataRef: TDateTime;
begin
  // Nome do contribuinte vindo do frmEdit
  lblNomeContribuinte.Caption := DM.nxtblContribuintes.FieldByName('NOME').AsString;

  // Mês atual e anterior
  rbMesAtual.Caption := FormatDateTime('mmmm', Date);
  rbMesAnterior.Caption := FormatDateTime('mmmm', IncMonth(Date, -1));;

  // Preencher ComboBox com os 12 meses anteriores
  cmbMeses.Items.Clear;
  for i := 2 to 13 do
  begin
    DataRef := IncMonth(Date, -i);
    cmbMeses.Items.Add(FormatDateTime('mmmm/yyyy', DataRef));
  end;

  // Valor pré-preenchido
  edtValor.Text := FormatFloat('0', DM.nxtblcontribuintes.FieldByName('VALOR_CONTRIB').AsFloat);
end;


procedure TfrmPagar.btnCancelarClick(Sender: TObject);
begin
  Close;
end;

procedure TfrmPagar.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  CanClose := PagamentoEfetuado;
  if not PagamentoEfetuado then
    if MessageDlg('Tem certeza de que deseja cancelar o pagamento?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
    begin
      ShowMessage('Pagamento cancelado');
      CanClose := True;
    end;
end;

procedure TfrmPagar.btnOKClick(Sender: TObject);
var
  MesSelecionado: TDateTime;
  ValorNovo, ValorAnterior: Double;
  PessoaID: Integer;
begin
  // Determinar mês selecionado
  if rbMesAtual.Checked then
    MesSelecionado := StartOfTheMonth(Date)
  else if rbMesAnterior.Checked then
    MesSelecionado := StartOfTheMonth(IncMonth(Date, -1))
  else if cmbMeses.ItemIndex >= 0 then
  begin
    try
      MesSelecionado := StrToDate('01/' + cmbMeses.Items[cmbMeses.ItemIndex]);
    except
      on E: EConvertError do
      begin
        ShowMessage('Formato de mês inválido. Use mm/yyyy.');
        Exit;
      end;
    end;
  end;


  // Obter ID da pessoa atual
  PessoaID := DM.nxtblContribuintes.FieldByName('ID_CONTRIB').AsInteger;
  ValorNovo := StrToFloatDef(edtValor.Text, 0);

  // Usar índice composto para localizar pagamento existente
  if DM.nxtblContribuicoes.Locate('ID_CONTRIB;MES_ANO', VarArrayOf([PessoaID, MesSelecionado]), []) then
  begin
    ValorAnterior := DM.nxtblContribuicoes.FieldByName('VALOR').AsFloat;
    ShowMessage('Já foi pago: R$ ' + FormatFloat('0.00', ValorAnterior));
    if ValorNovo <> ValorAnterior then
    begin
      if MessageDlg('Deseja atualizar o valor?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
      begin
        DM.nxtblContribuicoes.Edit;
        DM.nxtblContribuicoes.FieldByName('VALOR').AsFloat := ValorNovo;
        DM.nxtblContribuicoes.Post;
        ShowMessage('Valor atualizado com sucesso.');
      end;
    end;
  end
  else
  begin
    DM.nxtblContribuicoes.Append;
    DM.nxtblContribuicoes.FieldByName('ID_CONTRIB').AsInteger := PessoaID;
    DM.nxtblContribuicoes.FieldByName('MES_ANO').AsDateTime := StartOfTheMonth(MesSelecionado);
    DM.nxtblContribuicoes.FieldByName('VALOR').AsFloat := ValorNovo;
    DM.nxtblContribuicoes.Post;
    ShowMessage('Pagamento registrado com sucesso.');
  end;

  PagamentoEfetuado := True;
  Close;
end;
procedure TfrmPagar.edtValorEnter(Sender: TObject);
begin
  if edtValor.Text = '0' then
    edtValor.Text := '';
end;

end.
