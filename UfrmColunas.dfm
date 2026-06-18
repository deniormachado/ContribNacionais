object frmColunas: TfrmColunas
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = 'Colunas'
  ClientHeight = 187
  ClientWidth = 107
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OnCreate = FormCreate
  TextHeight = 13
  object chkLstBox: TCheckListBox
    Left = 0
    Top = 25
    Width = 107
    Height = 162
    Align = alClient
    ItemHeight = 18
    Items.Strings = (
      'REGIONAL'
      'NOME'
      'EMAIL'
      'TELEFONE'
      'TIPO_PAG'
      'OBS'
      'RESULTADO')
    TabOrder = 0
    ExplicitTop = 24
    ExplicitHeight = 163
  end
  object btnAplicar: TButton
    Left = 0
    Top = 0
    Width = 107
    Height = 25
    Align = alTop
    Caption = 'Aplicar'
    TabOrder = 1
    OnClick = btnAplicarClick
    ExplicitLeft = 8
    ExplicitWidth = 75
  end
end
