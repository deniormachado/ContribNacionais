program ContribNacionais;

uses
  Vcl.Forms,
  Unit1 in 'Unit1.pas' {Form1},
  UDM in 'UDM.pas' {DM: TDataModule},
  funcoes in '..\Global\funcoes.pas',
  UfrmFind in 'UfrmFind.pas' {frmFind},
  UfrmEdit in 'UfrmEdit.pas' {frmEdit},
  UTelefone in '..\Global\UTelefone.pas',
  UframeSenha in 'UframeSenha.pas' {frameSenha: TFrame},
  UExtrato in '..\Global\UExtrato.pas',
  Vcl.Themes,
  Vcl.Styles,
  UCdsSaveCSV in 'UCdsSaveCSV.pas',
  UFrameDBdate in 'UFrameDBdate.pas' {FrameDBdate: TFrame},
  UTable in '..\Global\UTable.pas',
  UfrmColunas in 'UfrmColunas.pas' {frmColunas},
  Urecord in '..\Global\Urecord.pas',
  UdbGridHelper in '..\Global\UdbGridHelper.pas',
  UComparaStr in '..\Global\UComparaStr.pas',
  UKeyCombo in '..\Global\UKeyCombo.pas',
  UfrmResultadoEnvio in 'UfrmResultadoEnvio.pas' {frmResultadoEnvio},
  UGlobal in 'UGlobal.pas',
  UfrmComunicacao in 'UfrmComunicacao.pas' {frmComunicacao},
  UMesesValores in 'UMesesValores.pas',
  UfrmPagar in 'UfrmPagar.pas' {frmPagar},
  UIAutomationClient_TLB in 'D:\Pastas Usuário HAL\Documentos\Embarcadero\Studio\23.0\Imports\UIAutomationClient_TLB.pas',
  DelphiZXingQRCode in 'DelphiZXingQRCode.pas',
  pmw_TLB in 'D:\Pastas Usuário HAL\Documentos\Embarcadero\Studio\23.0\Imports\pmw_TLB.pas',
  Excel4Delphi in '..\Componentes_Packages\Excel4Delphi\source\Excel4Delphi.pas',
  UctrlWhatsApp in '..\Global\UctrlWhatsApp.pas',
  UfrmTxtWhats in 'UfrmTxtWhats.pas' {frmTxtWhats},
  UfrmConfirmaContato in 'UfrmConfirmaContato.pas' {frmConfirmaContato};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  TStyleManager.TrySetStyle('CopperDark');
  Application.CreateForm(TDM, DM);
  Application.CreateForm(TForm1, Form1);
  Application.CreateForm(TfrmFind, frmFind);
  Application.CreateForm(TfrmEdit, frmEdit);
  Application.CreateForm(TfrmColunas, frmColunas);
  Application.CreateForm(TfrmResultadoEnvio, frmResultadoEnvio);
  Application.CreateForm(TfrmResultadoEnvio, frmResultadoEnvio);
  Application.CreateForm(TfrmComunicacao, frmComunicacao);
  Application.CreateForm(TfrmPagar, frmPagar);
  Application.CreateForm(TfrmTxtWhats, frmTxtWhats);
  Application.Run;
end.
