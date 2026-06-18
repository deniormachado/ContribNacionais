object FrameDBdate: TFrameDBdate
  Left = 0
  Top = 0
  Width = 95
  Height = 22
  TabOrder = 0
  DesignSize = (
    95
    22)
  object btnApaga: TSpeedButton
    Left = 77
    Top = -5
    Width = 16
    Height = 14
    AllowAllUp = True
    Caption = 'x'
    Flat = True
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clGray
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentFont = False
    OnClick = btnApagaClick
  end
  object DateTimePicker1: TDateTimePicker
    Left = 0
    Top = 0
    Width = 81
    Height = 21
    Anchors = [akLeft, akTop, akRight]
    Date = 42721.000000000000000000
    Time = 0.917727060186734900
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    TabStop = False
    OnChange = DateTimePicker1Change
    OnExit = DateTimePicker1Exit
  end
  object pnNull: TPanel
    Left = 2
    Top = 2
    Width = 64
    Height = 17
    Align = alCustom
    Anchors = [akLeft, akTop, akRight, akBottom]
    BevelOuter = bvNone
    Ctl3D = False
    ParentCtl3D = False
    TabOrder = 1
    object dbedt: TDBEdit
      Left = 0
      Top = 0
      Width = 61
      Height = 19
      BorderStyle = bsNone
      TabOrder = 0
      OnChange = dbedtChange
    end
  end
end
