object frmComunicacao: TfrmComunicacao
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = 'Comunica'#231#227'o'
  ClientHeight = 560
  ClientWidth = 1051
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnActivate = FormActivate
  OnClose = FormClose
  OnCloseQuery = FormCloseQuery
  OnShow = FormShow
  TextHeight = 13
  object statusBar: TStatusBar
    Left = 0
    Top = 541
    Width = 1051
    Height = 19
    Panels = <>
    SimplePanel = True
    ExplicitWidth = 960
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 313
    Height = 502
    Align = alLeft
    TabOrder = 0
    object Label2: TLabel
      Left = 8
      Top = 51
      Width = 41
      Height = 13
      Caption = 'Regional'
    end
    object Label3: TLabel
      Left = 8
      Top = 11
      Width = 19
      Height = 13
      Caption = 'CPF'
      FocusControl = DBEdit3
    end
    object Label4: TLabel
      Left = 8
      Top = 88
      Width = 27
      Height = 13
      Caption = 'Nome'
      FocusControl = DBEdit4
    end
    object Label8: TLabel
      Left = 8
      Top = 128
      Width = 58
      Height = 13
      Caption = 'Observa'#231#227'o'
    end
    object DBEdit3: TDBEdit
      Left = 73
      Top = 8
      Width = 134
      Height = 21
      DataField = 'CPF'
      DataSource = ds1
      ReadOnly = True
      TabOrder = 0
    end
    object DBEdit4: TDBEdit
      Left = 72
      Top = 85
      Width = 230
      Height = 21
      DataField = 'NOME'
      DataSource = ds1
      TabOrder = 2
    end
    object DBMemo1: TDBMemo
      Left = 72
      Top = 125
      Width = 233
      Height = 120
      DataField = 'OBS'
      DataSource = DM.dsContribuintes
      TabOrder = 3
    end
    object edtRegional: TEdit
      Left = 73
      Top = 48
      Width = 121
      Height = 21
      ReadOnly = True
      TabOrder = 1
    end
  end
  object pnlHistorico: TPanel
    Left = 650
    Top = 0
    Width = 330
    Height = 502
    BevelOuter = bvNone
    TabOrder = 2
  end
  object Panel3: TPanel
    Left = 313
    Top = 0
    Width = 738
    Height = 502
    Align = alClient
    TabOrder = 1
    ExplicitWidth = 647
    object Label11: TLabel
      Left = 1
      Top = 1
      Width = 736
      Height = 16
      Align = alTop
      Alignment = taCenter
      Caption = 'Comunica'#231#227'o'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      ExplicitWidth = 84
    end
    object lbl11: TLabel
      Left = 16
      Top = 296
      Width = 58
      Height = 57
      AutoSize = False
      Caption = 'Encaminha- mento'
      WordWrap = True
    end
    object lbl1: TLabel
      Left = 16
      Top = 128
      Width = 45
      Height = 13
      Caption = 'Resposta'
    end
    object dbmmoENCAMINHAMENTO: TDBMemo
      Left = 80
      Top = 293
      Width = 225
      Height = 188
      DataField = 'ENCAMINHAMENTO'
      DataSource = DM.dsContribuintes
      TabOrder = 6
    end
    object dbchkRECEBIDO: TDBCheckBox
      Left = 24
      Top = 32
      Width = 97
      Height = 17
      Caption = 'RECEBIDO'
      DataField = 'IND_RECEBIDO'
      DataSource = ds1
      TabOrder = 0
    end
    object dbchkLIDO: TDBCheckBox
      Left = 24
      Top = 53
      Width = 97
      Height = 17
      Caption = 'LIDO'
      DataField = 'IND_LIDO'
      DataSource = ds1
      TabOrder = 2
    end
    object dbchkRESPONDIDO: TDBCheckBox
      Left = 152
      Top = 32
      Width = 97
      Height = 17
      Caption = 'RESPONDIDO'
      DataField = 'IND_RESPONDIDO'
      DataSource = ds1
      TabOrder = 1
    end
    object dbmmoRESPOSTA: TDBMemo
      Left = 80
      Top = 125
      Width = 225
      Height = 150
      DataField = 'RESPOSTA'
      DataSource = DM.dsContribuintes
      TabOrder = 5
    end
    object dbchkIND_PAGO: TDBCheckBox
      Left = 152
      Top = 55
      Width = 97
      Height = 17
      Caption = 'PAGO'
      DataField = 'IND_PAGO'
      DataSource = ds1
      TabOrder = 3
    end
    object dbgrdHistorico: TDBGrid
      Left = 328
      Top = 55
      Width = 393
      Height = 426
      DataSource = DM.dsHistoricoContato
      TabOrder = 4
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'Tahoma'
      TitleFont.Style = []
      Columns = <
        item
          Expanded = False
          FieldName = 'ID_CONTRIB'
          Visible = False
        end
        item
          Expanded = False
          FieldName = 'DT_CONTATO'
          Title.Caption = 'Data'
          Width = 63
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'TIPO'
          Title.Caption = 'Tipo'
          Width = 84
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'DESCRICAO'
          Title.Caption = 'Descri'#231#227'o'
          Width = 211
          Visible = True
        end>
    end
  end
  object pnl1: TPanel
    Left = 0
    Top = 502
    Width = 1051
    Height = 39
    Align = alBottom
    TabOrder = 3
    ExplicitWidth = 960
    DesignSize = (
      1051
      39)
    object btnFechar: TButton
      Left = 974
      Top = 8
      Width = 57
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Salvar'
      TabOrder = 1
      OnClick = btnFecharClick
      ExplicitLeft = 883
    end
    object btnCancelar: TButton
      Left = 902
      Top = 8
      Width = 57
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Cancelar'
      Default = True
      TabOrder = 0
      OnClick = btnCancelarClick
      ExplicitLeft = 811
    end
  end
  object ds1: TDataSource
    AutoEdit = False
    DataSet = DM.nxtblContribuintes
    Left = 16
    Top = 192
  end
end
