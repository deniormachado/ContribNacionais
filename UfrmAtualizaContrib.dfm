object frmAtualizaContrib: TfrmAtualizaContrib
  Left = 0
  Top = 0
  Caption = 'Atualiza Contribui'#231#245'es'
  ClientHeight = 763
  ClientWidth = 1037
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poDesktopCenter
  OnCloseQuery = FormCloseQuery
  OnShow = FormShow
  TextHeight = 15
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 1037
    Height = 510
    Align = alClient
    Caption = 'Panel1'
    TabOrder = 0
    object DBGrid1: TDBGrid
      Left = 1
      Top = 1
      Width = 1035
      Height = 508
      Align = alClient
      DataSource = DataSource1
      PopupMenu = PopupMenu1
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -12
      TitleFont.Name = 'Segoe UI'
      TitleFont.Style = []
      OnCellClick = DBGrid1CellClick
      Columns = <
        item
          Expanded = False
          FieldName = 'Nome'
          Width = 190
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'Regional'
          Width = 65
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'Tipo'
          Width = 56
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'Contrib1'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'Contrib2'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'Check'
          Width = 44
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'Obs'
          Width = 191
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'Acao'
          Width = 57
          Visible = True
        end>
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 744
    Width = 1037
    Height = 19
    Panels = <>
  end
  object Panel2: TPanel
    Left = 0
    Top = 510
    Width = 1037
    Height = 234
    Align = alBottom
    Caption = 'Panel2'
    TabOrder = 1
    DesignSize = (
      1037
      234)
    object mmo1: TMemo
      Left = 1
      Top = 1
      Width = 1035
      Height = 194
      Align = alTop
      Lines.Strings = (
        'Mensagens')
      TabOrder = 0
    end
    object Button1: TButton
      Left = 950
      Top = 201
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Fechar'
      TabOrder = 2
      OnClick = Button1Click
    end
    object btnAplicar: TButton
      Left = 815
      Top = 201
      Width = 121
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Aplicar atualiza'#231#227'o'
      TabOrder = 1
      OnClick = btnAplicarClick
    end
  end
  object cds: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 840
    Top = 80
    object cdsNome: TStringField
      FieldName = 'Nome'
      Size = 40
    end
    object cdsRegional: TStringField
      FieldName = 'Regional'
    end
    object cdsTipo: TStringField
      FieldName = 'Tipo'
      Size = 10
    end
    object cdsContrib1: TFloatField
      FieldName = 'Contrib1'
      DisplayFormat = '###,##0.00'
    end
    object cdsContrib2: TFloatField
      FieldName = 'Contrib2'
      DisplayFormat = '###,##0.00'
    end
    object cdsCheck: TStringField
      FieldName = 'Check'
    end
    object cdsObs: TStringField
      FieldName = 'Obs'
      Size = 50
    end
    object cdsAcao: TStringField
      FieldName = 'Acao'
    end
  end
  object DataSource1: TDataSource
    DataSet = cds
    Left = 848
    Top = 152
  end
  object dlgOpenImport: TOpenDialog
    Left = 832
    Top = 240
  end
  object PopupMenu1: TPopupMenu
    Left = 688
    Top = 320
    object Excluir1: TMenuItem
      Caption = 'Excluir'
      OnClick = Excluir1Click
    end
  end
end
