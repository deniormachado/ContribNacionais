object frmEdit: TfrmEdit
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = 'Edi'#231#227'o dos dados o contato'
  ClientHeight = 530
  ClientWidth = 1046
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnCloseQuery = FormCloseQuery
  OnShow = FormShow
  TextHeight = 13
  object statusBar: TStatusBar
    Left = 0
    Top = 511
    Width = 1046
    Height = 19
    Panels = <>
    SimplePanel = True
  end
  object pnlEdit: TPanel
    Tag = 1
    Left = 0
    Top = 0
    Width = 433
    Height = 511
    Align = alLeft
    TabOrder = 0
    object Label1: TLabel
      Left = 9
      Top = 459
      Width = 54
      Height = 13
      Caption = 'Dt. Cancel.'
      FocusControl = DBEdit1
    end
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
    object Label5: TLabel
      Left = 8
      Top = 128
      Width = 24
      Height = 13
      Caption = 'Email'
      FocusControl = DBEdit5
    end
    object Label6: TLabel
      Left = 8
      Top = 168
      Width = 42
      Height = 13
      Caption = 'Telefone'
      FocusControl = DBEdit6
    end
    object Label7: TLabel
      Left = 8
      Top = 208
      Width = 45
      Height = 13
      Caption = 'Tipo Pag.'
    end
    object Label8: TLabel
      Left = 8
      Top = 248
      Width = 58
      Height = 13
      Caption = 'Observa'#231#227'o'
    end
    object Label9: TLabel
      Left = 8
      Top = 487
      Width = 54
      Height = 13
      Caption = 'Dt. Ult. Pg.'
      FocusControl = DBEdit2
    end
    object Label10: TLabel
      Left = 9
      Top = 431
      Width = 31
      Height = 13
      Caption = 'Status'
    end
    object lbl: TLabel
      Left = 259
      Top = 208
      Width = 55
      Height = 13
      Caption = 'Vlr.Contrib.'
      FocusControl = dbedtVALOR_CONTRIB
    end
    object DBEdit1: TDBEdit
      Left = 73
      Top = 456
      Width = 89
      Height = 21
      DataField = 'DT_CANCEL'
      DataSource = ds1
      TabOrder = 9
    end
    object DBEdit3: TDBEdit
      Left = 73
      Top = 8
      Width = 134
      Height = 21
      DataField = 'CPF'
      DataSource = ds1
      TabOrder = 0
      OnChange = DBEdit3Change
      OnExit = DBEdit3Exit
    end
    object DBEdit4: TDBEdit
      Left = 72
      Top = 85
      Width = 350
      Height = 21
      DataField = 'NOME'
      DataSource = ds1
      TabOrder = 2
    end
    object DBEdit5: TDBEdit
      Left = 72
      Top = 125
      Width = 350
      Height = 21
      DataField = 'EMAIL'
      DataSource = ds1
      TabOrder = 3
    end
    object DBEdit6: TDBEdit
      Left = 72
      Top = 165
      Width = 180
      Height = 21
      DataField = 'TELEFONE'
      DataSource = ds1
      TabOrder = 4
    end
    object DBMemo1: TDBMemo
      Left = 72
      Top = 245
      Width = 350
      Height = 165
      DataField = 'OBS'
      DataSource = DM.dsContribuintes
      TabOrder = 7
    end
    object cmbRegional: TComboBox
      Left = 74
      Top = 48
      Width = 145
      Height = 21
      Sorted = True
      TabOrder = 1
    end
    object cmbTipoPag: TComboBox
      Left = 73
      Top = 205
      Width = 145
      Height = 21
      TabOrder = 5
    end
    object DBEdit2: TDBEdit
      Left = 72
      Top = 484
      Width = 89
      Height = 21
      DataField = 'DT_ULT_CONTRIB'
      DataSource = ds1
      TabOrder = 10
    end
    object cmbStatus: TComboBox
      Left = 74
      Top = 428
      Width = 145
      Height = 21
      TabOrder = 8
    end
    object dbedtVALOR_CONTRIB: TDBEdit
      Left = 320
      Top = 205
      Width = 102
      Height = 21
      DataField = 'VALOR_CONTRIB'
      DataSource = ds1
      TabOrder = 6
    end
  end
  object Panel3: TPanel
    Left = 839
    Top = 0
    Width = 207
    Height = 511
    Align = alRight
    TabOrder = 2
    object Label11: TLabel
      Left = 1
      Top = 1
      Width = 205
      Height = 16
      Align = alTop
      Alignment = taCenter
      Caption = 'Pagamentos'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      ExplicitWidth = 80
    end
    object Panel2: TPanel
      Left = 1
      Top = 440
      Width = 205
      Height = 70
      Align = alBottom
      TabOrder = 1
      DesignSize = (
        205
        70)
      object btnFechar: TButton
        Left = 144
        Top = 32
        Width = 57
        Height = 25
        Anchors = [akRight, akBottom]
        Caption = 'Salvar'
        TabOrder = 2
        OnClick = btnFecharClick
      end
      object btnCancelar: TButton
        Left = 81
        Top = 32
        Width = 57
        Height = 25
        Anchors = [akRight, akBottom]
        Caption = 'Cancelar'
        Default = True
        TabOrder = 1
        OnClick = btnCancelarClick
      end
      object btnEditar: TButton
        Left = 18
        Top = 32
        Width = 57
        Height = 25
        Anchors = [akRight, akBottom]
        Caption = 'Editar'
        TabOrder = 0
        OnClick = btnEditarClick
      end
    end
    object dbgrdPagamentos: TDBGrid
      Left = 1
      Top = 17
      Width = 205
      Height = 423
      Align = alClient
      DataSource = DM.dsContribuicoes
      ReadOnly = True
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'Tahoma'
      TitleFont.Style = []
      Columns = <
        item
          Expanded = False
          FieldName = 'MES_ANO'
          Title.Caption = 'M'#234's/Ano'
          Width = 94
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'VALOR'
          Title.Caption = 'Valor'
          Width = 72
          Visible = True
        end>
    end
  end
  object pnl1: TPanel
    Left = 433
    Top = 0
    Width = 406
    Height = 511
    Align = alClient
    TabOrder = 1
    object lbl1: TLabel
      Left = 1
      Top = 1
      Width = 404
      Height = 16
      Align = alTop
      Alignment = taCenter
      Caption = 'Hist'#243'rico'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      ExplicitWidth = 57
    end
    object dbgrdHistorico: TDBGrid
      Left = 1
      Top = 17
      Width = 404
      Height = 493
      Align = alClient
      DataSource = DM.dsHistoricoContato
      ReadOnly = True
      TabOrder = 0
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
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'TIPO'
          Title.Caption = 'Tipo'
          Width = 63
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'DESCRICAO'
          Title.Caption = 'Descri'#231#227'o'
          Width = 243
          Visible = True
        end>
    end
  end
  object ds1: TDataSource
    AutoEdit = False
    DataSet = DM.nxtblContribuintes
    Left = 352
    Top = 40
  end
end
