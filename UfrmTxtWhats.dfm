object frmTxtWhats: TfrmTxtWhats
  Left = 0
  Top = 0
  Caption = 'Texto para o WhatsApp'
  ClientHeight = 644
  ClientWidth = 437
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnCloseQuery = FormCloseQuery
  OnShow = FormShow
  DesignSize = (
    437
    644)
  TextHeight = 15
  object reTxtWhats: TRichEdit
    Left = 0
    Top = 8
    Width = 429
    Height = 585
    Anchors = [akLeft, akTop, akRight, akBottom]
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Segoe UI'
    Font.Style = []
    Lines.Strings = (
      'reTxtWhats')
    ParentFont = False
    ScrollBars = ssVertical
    SpellChecking = True
    TabOrder = 0
  end
  object btnDescartar: TButton
    Left = 232
    Top = 611
    Width = 75
    Height = 25
    Anchors = [akRight, akBottom]
    Caption = 'Descartar'
    TabOrder = 1
    OnClick = btnDescartarClick
  end
  object btnSalvarFechar: TButton
    Left = 328
    Top = 611
    Width = 101
    Height = 25
    Anchors = [akRight, akBottom]
    Caption = 'Salvar e fechar'
    TabOrder = 2
    OnClick = btnSalvarFecharClick
  end
  object dlgOpenMsgWhats: TOpenDialog
    DefaultExt = '.txt'
    FileName = 'MsgWhats.txt'
    Filter = 'Texto|*.txt'
    Title = 'Arquivo com a msg a ser enviada no Whats'
    Left = 145
    Top = 408
  end
end
