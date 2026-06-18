object frmFind: TfrmFind
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = 'Localizar'
  ClientHeight = 77
  ClientWidth = 522
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  KeyPreview = True
  Position = poOwnerFormCenter
  OnActivate = FormActivate
  OnClick = FormActivate
  OnKeyUp = FormKeyUp
  TextHeight = 13
  object edtProcurado: TEdit
    Left = 112
    Top = 16
    Width = 345
    Height = 21
    TabOrder = 2
    Text = 'edtProcurado'
  end
  object btnProcura: TButton
    Left = 463
    Top = 14
    Width = 57
    Height = 25
    Caption = 'Procura'
    TabOrder = 0
    OnClick = btnProcuraClick
  end
  object btnFechar: TButton
    Left = 463
    Top = 45
    Width = 57
    Height = 25
    Caption = 'Fechar'
    ModalResult = 8
    TabOrder = 5
    OnClick = btnFecharClick
  end
  object cmbCampo: TComboBox
    Left = 8
    Top = 16
    Width = 82
    Height = 21
    TabOrder = 1
    Items.Strings = (
      'Amigos'
      'Cargo'
      'Endereco'
      'Facebook'
      'Nome'
      'Nome_Empresa'
      'Observacao'
      'Reserva'
      'Telefone'
      'WhatsApp')
  end
  object btnEditar: TButton
    Left = 400
    Top = 43
    Width = 57
    Height = 25
    Caption = 'Editar'
    ModalResult = 8
    TabOrder = 4
    OnClick = btnEditarClick
  end
  object DBNavigator1: TDBNavigator
    Left = 328
    Top = 43
    Width = 54
    Height = 25
    DataSource = DM.dsContribuintes
    VisibleButtons = [nbPrior, nbNext]
    TabOrder = 3
  end
end
