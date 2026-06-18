object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'Contribui'#231#245'es Nacionais'
  ClientHeight = 774
  ClientWidth = 1275
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  KeyPreview = True
  Position = poDesigned
  OnClose = FormClose
  OnResize = FormResize
  OnShow = FormShow
  TextHeight = 13
  object statusBar: TStatusBar
    Left = 0
    Top = 755
    Width = 1275
    Height = 19
    Panels = <
      item
        Width = 100
      end
      item
        Width = 500
      end
      item
        Width = 500
      end
      item
        Alignment = taRightJustify
        Width = 50
      end>
  end
  object pnlLateral: TPanel
    Left = 938
    Top = 0
    Width = 337
    Height = 755
    Align = alRight
    Color = clMoneyGreen
    ParentBackground = False
    TabOrder = 2
    Visible = False
    object pgcBotoes: TPageControl
      Left = 1
      Top = 1
      Width = 335
      Height = 323
      ActivePage = tsManutencao
      Align = alClient
      MultiLine = True
      TabOrder = 0
      TabPosition = tpLeft
      OnChange = pgcBotoesChange
      object tsContatos: TTabSheet
        Caption = 'Contribuintes'
        ImageIndex = 4
        object pnl6: TPanel
          Tag = 1
          Left = 0
          Top = 0
          Width = 307
          Height = 315
          Align = alClient
          Color = clMoneyGreen
          ParentBackground = False
          TabOrder = 0
          object btnEnviarWhats: TButton
            Tag = 1
            Left = 15
            Top = 47
            Width = 75
            Height = 25
            Caption = 'Enviar Whats'
            TabOrder = 1
            OnClick = btnEnviarWhatsClick
          end
          object btnImportExcel: TButton
            Tag = 1
            Left = 15
            Top = 16
            Width = 121
            Height = 25
            Hint = 'Importar'
            Caption = 'Importar contribui'#231#245'es'
            ParentShowHint = False
            ShowHint = True
            TabOrder = 0
            OnClick = btnImportExcelClick
          end
        end
      end
      object tsManutencao: TTabSheet
        Caption = 'Manuten'#231#227'o'
        ImageIndex = 6
        object pnl1: TPanel
          Left = 0
          Top = 0
          Width = 307
          Height = 315
          Align = alClient
          ParentBackground = False
          ParentColor = True
          TabOrder = 0
          object btnListaAtualAtivos: TButton
            Left = 11
            Top = 311
            Width = 129
            Height = 25
            Hint = 'Carga Lista Atual Ativos'
            Caption = 'Carga Lista Atual Ativos'
            ParentShowHint = False
            ShowHint = True
            TabOrder = 5
          end
          object btnTelefXwhats: TButton
            Left = 14
            Top = 46
            Width = 97
            Height = 25
            Caption = 'Formata Whats'
            Enabled = False
            TabOrder = 1
            OnClick = btnTelefXwhatsClick
          end
          object btnEmpty: TButton
            Tag = 1
            Left = 14
            Top = 133
            Width = 124
            Height = 25
            Hint = 'Empty'
            Caption = 'Esvaziar (CUIDADO)'
            Enabled = False
            ParentShowHint = False
            ShowHint = True
            TabOrder = 4
            OnClick = btnEmptyClick
          end
          object Button2: TButton
            Tag = 1
            Left = 14
            Top = 75
            Width = 113
            Height = 25
            Caption = 'Limpar Tags (filtro)'
            Enabled = False
            TabOrder = 2
            OnClick = Button2Click
          end
          object btnLimpaResultados: TButton
            Tag = 1
            Left = 14
            Top = 104
            Width = 113
            Height = 25
            Caption = 'Limpar Resultados'
            Enabled = False
            TabOrder = 3
            OnClick = btnLimpaResultadosClick
          end
          inline frameSenhaDesbloqueio: TframeSenha
            Left = 10
            Top = 6
            Width = 101
            Height = 39
            TabOrder = 0
            ExplicitLeft = 10
            ExplicitTop = 6
            inherited edtSenha: TLabeledEdit
              Left = 4
              Top = 13
              EditLabel.Width = 90
              EditLabel.Height = 13
              EditLabel.ExplicitLeft = 4
              EditLabel.ExplicitTop = -3
              EditLabel.ExplicitWidth = 90
              EditLabel.ExplicitHeight = 13
              OnChange = frameSenhaDesbloqueioedtSenhaChange
              ExplicitLeft = 4
              ExplicitTop = 13
            end
          end
        end
      end
      object tsRelatorios: TTabSheet
        Caption = 'Relat'#243'rios'
        ImageIndex = 7
        object pnl4: TPanel
          Left = 0
          Top = 0
          Width = 307
          Height = 315
          Align = alClient
          Color = clMoneyGreen
          ParentBackground = False
          TabOrder = 0
          DesignSize = (
            307
            315)
          object btnExportar: TButton
            Left = 21
            Top = 74
            Width = 75
            Height = 25
            Anchors = [akTop, akRight]
            Caption = 'Exportar'
            Enabled = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 2
          end
          object btnListaWhats2: TButton
            Left = 21
            Top = 103
            Width = 90
            Height = 25
            Caption = 'Criar Lista Whats'
            Enabled = False
            TabOrder = 3
          end
          object btnTotais: TButton
            Left = 21
            Top = 45
            Width = 75
            Height = 25
            Caption = 'Totais'
            Enabled = False
            TabOrder = 1
            OnClick = btnTotaisClick
          end
          object btnSalvaView: TButton
            Left = 21
            Top = 16
            Width = 75
            Height = 25
            Caption = 'Salva View'
            TabOrder = 0
            OnClick = btnSalvaViewClick
          end
        end
      end
    end
    object mmo1: TMemo
      Left = 1
      Top = 324
      Width = 335
      Height = 430
      Align = alBottom
      Color = clInfoBk
      Lines.Strings = (
        'Observa'#231#245'es:')
      PopupMenu = popMmo1
      ScrollBars = ssBoth
      TabOrder = 1
    end
  end
  object pnlPrincipal: TPanel
    Left = 0
    Top = 0
    Width = 920
    Height = 755
    Align = alClient
    Caption = 'pnlPrincipal'
    TabOrder = 0
    object dbgrdSocios: TDBGrid
      Left = 1
      Top = 21
      Width = 918
      Height = 691
      Align = alClient
      DataSource = DM.dsContribuintes
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit, dgTitleClick, dgTitleHotTrack]
      ParentFont = False
      PopupMenu = popGrid
      TabOrder = 1
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clMaroon
      TitleFont.Height = -11
      TitleFont.Name = 'Tahoma'
      TitleFont.Style = [fsBold]
      OnDrawColumnCell = dbgrdSociosDrawColumnCell
      OnDblClick = dbgrdSociosDblClick
      OnMouseWheelDown = dbgrdSociosMouseWheelDown
      OnMouseWheelUp = dbgrdSociosMouseWheelUp
      OnTitleClick = dbgrdSociosTitleClick
      Columns = <
        item
          Expanded = False
          FieldName = 'ID_CONTRIB'
          Title.Caption = 'ID'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'REGIONAL'
          Title.Caption = 'Regional'
          Width = 90
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'CPF'
          Visible = False
        end
        item
          Expanded = False
          FieldName = 'NOME'
          Title.Caption = 'Nome'
          Width = 226
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'EMAIL'
          Title.Caption = 'e-mail'
          Visible = False
        end
        item
          Expanded = False
          FieldName = 'TELEFONE'
          Title.Caption = 'Fone'
          Width = 100
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'STATUS'
          Title.Caption = 'Status'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'TIPO_PAG'
          Title.Caption = 'Tipo Pag.'
          Width = 75
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'VALOR_CONTRIB'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'DT_ULT_CONTRIB'
          Title.Caption = 'Dt. Ult. Contrib.'
          Visible = False
        end
        item
          Expanded = False
          FieldName = 'DT_CANCEL'
          Title.Caption = 'Dt. Cancel'
          Visible = False
        end
        item
          Expanded = False
          FieldName = 'OBS'
          Title.Caption = 'Observa'#231#227'o'
          Width = 90
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'RESULTADO'
          Title.Caption = 'Resultado'
          Width = 90
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'MARK'
          Width = 1
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'IND_RECEBIDO'
          Width = 64
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'IND_LIDO'
          Width = 64
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'IND_RESPONDIDO'
          Width = 64
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'IND_PAGO'
          Width = 64
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'RESPOSTA'
          Title.Caption = 'Resposta'
          Width = 45
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'ENCAMINHAMENTO'
          Title.Caption = 'Encaminhamento'
          Width = 64
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'MES_0'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'MES_1'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'MES_2'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'MES_3'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'MES_4'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'MES_5'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'MES_6'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'MES_7'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'MES_8'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'MES_9'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'MES_10'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'MES_11'
          Visible = True
        end>
    end
    object pnl3: TPanel
      Left = 1
      Top = 712
      Width = 918
      Height = 42
      Align = alBottom
      Color = clSilver
      ParentBackground = False
      TabOrder = 3
      DesignSize = (
        918
        42)
      object lbl1: TLabel
        Left = 10
        Top = 10
        Width = 32
        Height = 13
        Anchors = [akLeft, akBottom]
        Caption = 'Filtrar:'
        ParentShowHint = False
        ShowHint = True
      end
      object edtFiltro: TEdit
        Left = 48
        Top = 10
        Width = 77
        Height = 21
        Anchors = [akLeft, akRight, akBottom]
        ParentShowHint = False
        ShowHint = True
        TabOrder = 4
      end
      object btnLimpa: TBitBtn
        Left = 112
        Top = 12
        Width = 17
        Height = 15
        Anchors = [akRight, akBottom]
        Glyph.Data = {
          32010000424D3201000000000000360000002800000009000000090000000100
          180000000000FC000000130B0000130B00000000000000000000FFFFFFF3F6F8
          B8B6B4FFFEFDFFFFFFFEFEFEFFFFFFFFFFFFFFFFFF00FFFFFF6F8498070301C0
          B09EF6FAFD4952607D7365FBF8F3FFFFFF00FFFFFF96A8B90003061D110C616C
          6F000000060300D6C5B3FFFFFF00FFFFFFFEFFFF738599010103000000010100
          94806EFFFFFEFFFFFF00FFFFFFFFFFFFF6FCFF182736000000332012FBF7EFFF
          FFFFFFFFFF00FFFFFFFFFFFFB9CBDB0204070000000301009C8C78FFFEFEFFFF
          FF00FFFFFFFEFFFF415469020000968C8026313B070402B2A08FFFFFFF00FFFF
          FFF1F8FD23303D5C4A38FEFDFBE1E6ED1D303B0E0903E0D0C200FFFFFFFFFFFF
          EEF4F8F1ECE9FFFFFFFFFFFFDDEAF18E8480FEFCF800}
        TabOrder = 6
        OnClick = btnLimpaClick
      end
      object btnFiltrar: TButton
        Left = 129
        Top = 10
        Width = 25
        Height = 25
        Anchors = [akRight, akBottom]
        Caption = '~'
        Default = True
        Font.Charset = SYMBOL_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'Webdings'
        Font.Style = [fsBold]
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
        TabOrder = 5
        OnClick = btnFiltrarClick
      end
      object dbnvgr: TDBNavigator
        Left = 705
        Top = 8
        Width = 203
        Height = 27
        DataSource = DM.dsContribuintes
        VisibleButtons = [nbFirst, nbLast, nbInsert, nbDelete, nbEdit, nbPost, nbCancel]
        Anchors = [akRight, akBottom]
        Hints.Strings = (
          'In'#237'cio da tabela'
          'Prior record'
          'Next record'
          'Fim da tabela'
          'Insert record'
          'Delete record'
          'Edit record'
          'Confirmar altera'#231#227'o'
          'Cancelar altera'#231#227'o'
          'Refresh data'
          'Apply updates'
          'Cancel updates')
        TabOrder = 3
        OnClick = dbnvgrClick
      end
      object pnlFiltros: TPanel
        Left = 172
        Top = -4
        Width = 338
        Height = 41
        Anchors = [akTop, akRight]
        TabOrder = 0
        object chkMostrarTodos: TCheckBox
          Left = 10
          Top = 2
          Width = 58
          Height = 17
          Caption = 'Todos '
          TabOrder = 0
          OnClick = chkMostrarTodosClick
        end
        object chkComCPF: TCheckBox
          Left = 83
          Top = 3
          Width = 74
          Height = 17
          Caption = 'Com CPF'
          TabOrder = 1
          OnClick = chkMostrarTodosClick
        end
        object chkMarcados: TCheckBox
          Left = 10
          Top = 23
          Width = 67
          Height = 17
          Caption = 'Marcados'
          TabOrder = 4
          OnClick = chkMostrarTodosClick
        end
        object chkPgPIX: TCheckBox
          Left = 83
          Top = 23
          Width = 74
          Height = 17
          Caption = 'pg p/PIX'
          TabOrder = 5
          OnClick = chkMostrarTodosClick
        end
        object chkSite: TCheckBox
          Left = 162
          Top = 3
          Width = 74
          Height = 17
          Caption = 'Site'
          Checked = True
          State = cbChecked
          TabOrder = 2
          OnClick = chkMostrarTodosClick
        end
        object chkAtrasados: TCheckBox
          Left = 242
          Top = 3
          Width = 74
          Height = 22
          Caption = 'Atrasados'
          TabOrder = 3
          OnClick = chkMostrarTodosClick
        end
        object chkPOA: TCheckBox
          Left = 163
          Top = 24
          Width = 73
          Height = 17
          Caption = 'P. Alegre'
          Checked = True
          State = cbChecked
          TabOrder = 6
          OnClick = chkMostrarTodosClick
        end
        object chkMsgNaoEnviada: TCheckBox
          Left = 242
          Top = 24
          Width = 96
          Height = 22
          Caption = 'Msg '#209' Enviada'
          TabOrder = 7
          OnClick = chkMostrarTodosClick
        end
      end
      object btnCarregarValoresPg: TButton
        Left = 596
        Top = 8
        Width = 103
        Height = 25
        Anchors = [akTop, akRight]
        Caption = 'Carregar Valores Pg'
        TabOrder = 2
        StyleName = 'Windows'
        OnClick = btnCarregarValoresPgClick
      end
      object Button8: TButton
        Left = 516
        Top = 8
        Width = 74
        Height = 25
        Anchors = [akTop, akRight]
        Caption = 'Texto Whats'
        TabOrder = 1
        StyleName = 'Windows'
        OnClick = Button8Click
      end
    end
    object pnlTop: TPanel
      Left = 1
      Top = 1
      Width = 918
      Height = 20
      Align = alTop
      TabOrder = 0
      object btnColunas: TButton
        Left = 0
        Top = -2
        Width = 75
        Height = 23
        Caption = 'Colunas'
        TabOrder = 0
        OnClick = btnColunasClick
      end
      object cmbViews: TComboBox
        Left = 95
        Top = -1
        Width = 258
        Height = 21
        Style = csDropDownList
        TabOrder = 1
        OnChange = cmbViewsChange
        Items.Strings = (
          'Todas colunas'
          'Contatos'
          'Caracteriza'#231#227'o'
          'Comunica'#231#227'o'
          'Pagamentos')
      end
      object edtPesqNome: TEdit
        Left = 377
        Top = 0
        Width = 201
        Height = 20
        AutoSize = False
        TabOrder = 2
        Text = 'Pesquisa nome'
        OnEnter = edtPesqNomeEnter
        OnKeyUp = edtPesqNomeKeyUp
      end
    end
    object dbgrd1: TDBGrid
      Left = 560
      Top = 316
      Width = 320
      Height = 369
      DataSource = DM.dsContribuicoes
      TabOrder = 2
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'Tahoma'
      TitleFont.Style = []
      Visible = False
    end
  end
  object pnlSplitter: TPanel
    Left = 920
    Top = 0
    Width = 18
    Height = 755
    Hint = 'Clique para painel lalatel'
    Align = alRight
    Color = clMoneyGreen
    Font.Charset = SYMBOL_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Wingdings'
    Font.Style = [fsBold]
    ParentBackground = False
    ParentFont = False
    ParentShowHint = False
    ShowHint = True
    TabOrder = 1
    OnClick = pnlSplitterClick
    OnResize = pnlSplitterResize
    object img: TImage
      Left = 0
      Top = 365
      Width = 20
      Height = 20
      Picture.Data = {
        0954506E67496D61676589504E470D0A1A0A0000000D49484452000000130000
        000B080200000012B7216D000000097048597300000EC400000EC401952B0E1B
        000001764944415478DA63FCFFFF3F0318FCFFFFEFFB978FDF7E31F0F2F1B3B3
        328185FEFDF8F2E9E36F067E5E5E0E56660654C008D5F9FBDBAD2B67562D9979
        EDBB6C7149A5B1123F48F0E7A703CB27B4EE7C14E41FECE3622725C4CDCC84A2
        F3DFAFEF1FEE9F3A3069CAA425DB8E495985CF9D3ED14A4510ACF3E38ED9B5E1
        55F38564B522D3CA13C25C5425F918E13A3FBEB8B775C5D445CBB69DBC7AFFFD
        D71F6ACEB1F367A0E80C2B9BF1ED379390A4B28193476D65A5ADBA0854E7C90D
        933BFBA7EE3B75FBE3F7BF407763D5F9F9FB6F4626163631C59CE2EAC2F44869
        5E3690CEB74F6F1E3FB071E1E4059B4FDFF8F1F71F0E9D7FF924B40293927262
        83745464395840DE65FCF7F7F7C737F78FAE5DD93B6BEEFE0B0FB0EAFCCF29EA
        14949193156BAF27C7060B2558D8FEFFF7F3FBD727F7AFDC7FF35747CF544290
        1D24F8E7E7A36BE72E7F62D157571517E263616662C4122BD028FDFBEBD71F16
        16366666889AFF7F7EFDFA0BF4210B33B21E2C3A4902E4EB04004D96C9EB7D1B
        A0EF0000000049454E44AE426082}
      Transparent = True
      OnClick = pnlSplitterClick
    end
  end
  object dlgOpenImport: TOpenDialog
    DefaultExt = '.csv'
    Filter = 'Excel|*.xlsx'
    Title = 'V'#226'o ser exclu'#237'dos todos os dados'
    Left = 480
    Top = 280
  end
  object dlgSave: TSaveDialog
    DefaultExt = '.csv'
    Filter = 'CSV|*.csv'
    Left = 552
    Top = 392
  end
  object tmrSalva: TTimer
    Interval = 100000
    Left = 376
    Top = 224
  end
  object popMmo1: TPopupMenu
    Left = 558
    Top = 552
    object mniLimpar: TMenuItem
      Caption = 'Limpar'
      OnClick = mniLimparClick
    end
    object mniCopiar: TMenuItem
      Caption = 'Copiar'
      OnClick = mniCopiarClick
    end
    object mniSalvarcomo: TMenuItem
      Caption = 'Salvar como'
      OnClick = mniSalvarcomoClick
    end
  end
  object dlgOpenVCF: TOpenDialog
    DefaultExt = '.VCF'
    Filter = 
      'Texto com separador de colunas|*.csv|Arquivo de contatos VCF|*.v' +
      'cf|Arquivo de texto c/ sep. de colunas|*.txt'
    FilterIndex = 2
    Left = 480
    Top = 488
  end
  object popGrid: TPopupMenu
    Left = 152
    Top = 80
    object mniDeletar: TMenuItem
      Caption = 'Deletar'
      OnClick = mniDeletarClick
    end
    object mniAlterar: TMenuItem
      Caption = 'Alterar'
      ShortCut = 16449
      OnClick = mniAlterarClick
    end
    object mniIncluir: TMenuItem
      Caption = 'Incluir'
      OnClick = mniIncluirClick
    end
    object N1: TMenuItem
      Caption = '-'
    end
    object mniWhatsDenior: TMenuItem
      Caption = 'Whats Denior'
      OnClick = mniWhatsDeniorClick
    end
    object mniEnviarWhats: TMenuItem
      Caption = 'Enviar Um Whats'
      ShortCut = 24697
      OnClick = mniEnviarWhatsClick
    end
    object Whatsptodosmostrados1: TMenuItem
      Caption = 'Whats p/todos mostrados'
      OnClick = btnEnviarWhatsClick
    end
    object N2: TMenuItem
      Caption = '-'
    end
    object mniHashtags: TMenuItem
      Caption = 'Hashtags'
      object mniPARTE1: TMenuItem
        Caption = '#PARTE1'
        OnClick = mniPARTE1Click
      end
      object mniPARTE2: TMenuItem
        Caption = '#PARTE2'
        OnClick = mniPARTE1Click
      end
      object mniPARTE3: TMenuItem
        Caption = '#PARTE3'
        OnClick = mniPARTE1Click
      end
    end
    object mniN2: TMenuItem
      Caption = '-'
    end
    object mniMarcar: TMenuItem
      Caption = 'Marcar'
      OnClick = mniMarcarClick
    end
    object mniDesmarcar: TMenuItem
      Caption = 'Desmarcar'
      OnClick = mniDesmarcarClick
    end
    object mniDesmarcarTodos: TMenuItem
      Caption = 'Desmarcar Todos'
      OnClick = mniDesmarcarTodosClick
    end
    object mniN3: TMenuItem
      Caption = '-'
    end
    object mniPagar1: TMenuItem
      Caption = 'Pagar'
      Visible = False
      OnClick = mniPagar1Click
    end
    object mniLimparResultado: TMenuItem
      Caption = 'Limpar Resultado'
      ShortCut = 16460
      OnClick = mniLimparResultadoClick
    end
  end
  object ApplicationEvents1: TApplicationEvents
    OnMessage = ApplicationEvents1Message
    Left = 288
    Top = 136
  end
end
