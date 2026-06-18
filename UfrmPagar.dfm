object frmPagar: TfrmPagar
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = 'Pagar'
  ClientHeight = 249
  ClientWidth = 225
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poMainFormCenter
  OnCloseQuery = FormCloseQuery
  OnShow = FormShow
  TextHeight = 15
  object lblNomeContribuinte: TLabel
    Left = 16
    Top = 8
    Width = 113
    Height = 15
    Caption = 'lblNomeContribuinte'
  end
  object lblPagar: TLabel
    Left = 16
    Top = 48
    Width = 33
    Height = 15
    Caption = 'Pagar:'
  end
  object lblValor: TLabel
    Left = 16
    Top = 179
    Width = 29
    Height = 15
    Caption = 'Valor:'
  end
  object rbMesAnterior: TRadioButton
    Left = 16
    Top = 72
    Width = 113
    Height = 17
    Caption = 'rbMesAnterior'
    TabOrder = 0
  end
  object rbMesAtual: TRadioButton
    Left = 16
    Top = 104
    Width = 113
    Height = 17
    Caption = 'rbMesAtual'
    Checked = True
    TabOrder = 1
    TabStop = True
  end
  object rbOutroMes: TRadioButton
    Left = 16
    Top = 136
    Width = 113
    Height = 17
    Caption = 'Outro M'#234's'
    TabOrder = 3
  end
  object cmbMeses: TComboBox
    Left = 96
    Top = 133
    Width = 105
    Height = 23
    Style = csDropDownList
    TabOrder = 2
  end
  object edtValor: TEdit
    Left = 80
    Top = 176
    Width = 121
    Height = 23
    NumbersOnly = True
    TabOrder = 4
    Text = 'edtValor'
    OnEnter = edtValorEnter
  end
  object btnCancelar: TButton
    Left = 65
    Top = 216
    Width = 65
    Height = 25
    Caption = 'Cancelar'
    TabOrder = 5
    OnClick = btnCancelarClick
  end
  object btnOK: TButton
    Left = 136
    Top = 216
    Width = 65
    Height = 25
    Caption = 'OK'
    TabOrder = 6
    OnClick = btnOKClick
  end
end
