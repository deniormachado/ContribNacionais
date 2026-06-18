object frmResultadoEnvio: TfrmResultadoEnvio
  Left = 0
  Top = 0
  BorderIcons = []
  BorderStyle = bsDialog
  Caption = 'Informe resultado do envio'
  ClientHeight = 58
  ClientWidth = 211
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  TextHeight = 15
  object BitBtn1: TBitBtn
    Left = 1
    Top = 0
    Width = 75
    Height = 25
    Caption = 'Enviado OK'
    TabOrder = 0
    OnClick = BitBtn1Click
  end
  object BitBtn2: TBitBtn
    Left = 82
    Top = 0
    Width = 56
    Height = 25
    Caption = 'Cancelar'
    TabOrder = 1
    OnClick = BitBtn2Click
  end
  object BitBtn3: TBitBtn
    Left = 98
    Top = 31
    Width = 85
    Height = 25
    Caption = 'Falha 9 d'#237'gitos'
    TabOrder = 4
    OnClick = BitBtn3Click
  end
  object BitBtn4: TBitBtn
    Left = 1
    Top = 31
    Width = 85
    Height = 25
    Caption = 'Falha 8 d'#237'gitos'
    TabOrder = 3
    OnClick = BitBtn4Click
  end
  object BitBtn5: TBitBtn
    Left = 144
    Top = 0
    Width = 39
    Height = 25
    Caption = 'Parar'
    TabOrder = 2
    OnClick = BitBtn5Click
  end
end
