object frmPesqFacebook: TfrmPesqFacebook
  Left = 0
  Top = 0
  Caption = 'Pesquisa no Facebook'
  ClientHeight = 641
  ClientWidth = 923
  Color = clBtnFace
  TransparentColorValue = clPurple
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poDesktopCenter
  OnClose = FormClose
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 13
  object pnlResultados: TPanel
    Left = 475
    Top = 70
    Width = 464
    Height = 574
    Color = clInfoBk
    ParentBackground = False
    TabOrder = 4
    object lbl5: TLabel
      Left = 14
      Top = 4
      Width = 323
      Height = 13
      Caption = '1) O metal'#250'rgico tem algum membro da Chapa como amigo? Quais? '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object lbl9: TLabel
      Left = 23
      Top = 215
      Width = 3
      Height = 13
    end
    object lbl8: TLabel
      Left = 14
      Top = 192
      Width = 381
      Height = 26
      Caption = 
        '5) Copie aqui o link do perfil do contato, da barra de endere'#231'o ' +
        '(Ctrl-C / Ctrl-V). '#13#10'Exemplo: https://m.facebook.com/luis.carlos' +
        'deoliveiraferreira.9 *'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object lbl7: TLabel
      Left = 14
      Top = 162
      Width = 257
      Height = 13
      Caption = '4) Qual o telefone que aparece no perfil, se aparece?'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label1: TLabel
      Left = 14
      Top = 134
      Width = 258
      Height = 13
      Caption = '3) Qual a empresa que aparece no perfil, se aparece?'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object edtTelPerfil: TEdit
      Left = 277
      Top = 159
      Width = 171
      Height = 21
      TabOrder = 4
    end
    object edtEmpresa: TEdit
      Left = 278
      Top = 132
      Width = 170
      Height = 21
      TabOrder = 3
    end
    object edtPerfil: TEdit
      Left = 14
      Top = 224
      Width = 435
      Height = 21
      TabOrder = 5
    end
    object rgCidade: TRadioGroup
      Left = 14
      Top = 66
      Width = 434
      Height = 54
      Columns = 2
      Items.Strings = (
        'Caxias do Sul'
        'Farroupilha'
        'Nenhuma dessas'
        'N'#227'o h'#225' informa'#231#227'o')
      TabOrder = 2
    end
    object edtAmigo: TEdit
      Left = 14
      Top = 20
      Width = 434
      Height = 21
      TabOrder = 0
    end
    object btnCancelarEstaPesquisa: TButton
      Left = 287
      Top = 545
      Width = 50
      Height = 25
      Caption = 'Cancelar'
      TabOrder = 7
      Visible = False
      OnClick = btnCancelarEstaPesquisaClick
    end
    object btnSalvarResultado: TButton
      Left = 398
      Top = 545
      Width = 50
      Height = 25
      Caption = 'Salvar'
      Default = True
      TabOrder = 9
      Visible = False
      OnClick = btnSalvarResultadoClick
    end
    object pnl4: TPanel
      Left = 14
      Top = 59
      Width = 434
      Height = 21
      BevelInner = bvLowered
      BevelOuter = bvSpace
      TabOrder = 1
      object lbl6: TLabel
        Left = 8
        Top = 5
        Width = 178
        Height = 13
        Caption = '2) Qual a cidade onde reside o s'#243'cio?'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlue
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
    end
    object mmoObsContato: TMemo
      Left = 2
      Top = 487
      Width = 447
      Height = 54
      Lines.Strings = (
        'Observa'#231#245'es do contato')
      TabOrder = 6
      OnEnter = mmoObsContatoEnter
    end
    object btnNaoEncontrado: TButton
      Left = 342
      Top = 545
      Width = 50
      Height = 25
      Hint = 'N'#227'o encontrado perfil no Facebook.'
      Caption = 'N'#227'o tem'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 8
      Visible = False
      OnClick = btnNaoEncontradoClick
    end
  end
  object pnlHeader: TPanel
    Left = 0
    Top = 0
    Width = 923
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 927
    object lbl1: TLabel
      Left = 476
      Top = 2
      Width = 261
      Height = 19
      AutoSize = False
      Caption = 'Complemento da pesq. (al'#233'm do nome)'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      WordWrap = True
    end
    object lbl4: TLabel
      Left = 3
      Top = 4
      Width = 233
      Height = 13
      Caption = 'Ao dar duplo-clique em um nome da lista:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object edtComplemento: TEdit
      Left = 475
      Top = 16
      Width = 224
      Height = 21
      TabOrder = 1
    end
    object rbIrParaPesq: TRadioButton
      Left = 3
      Top = 18
      Width = 113
      Height = 17
      Caption = 'Ir Para Pesquisa'
      Checked = True
      ParentShowHint = False
      ShowHint = True
      TabOrder = 2
      TabStop = True
    end
    object rbApenasCopiar: TRadioButton
      Left = 106
      Top = 18
      Width = 130
      Height = 17
      Hint = '|fhfghhdfh'#13#10'fghdfgh'#13#10'dfg'#13#10'hf'#13#10'gh'#13#10'dfh'#13#10'dfgh'#13#10
      Caption = 'Copiar link (Ctrl-C)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 3
    end
    object pnlEmEdicao: TPanel
      Left = 823
      Top = 14
      Width = 97
      Height = 25
      Hint = 
        'Indica que o formul'#225'rio est'#225' aberto para digita'#231#227'o dos resultado' +
        'ss'
      Caption = 'Em Edi'#231#227'o'
      Color = clRed
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clYellow
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentBackground = False
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
    end
    object btnCarregarDaSelecao: TButton
      Left = 242
      Top = 10
      Width = 115
      Height = 25
      Caption = 'Carregar da Sele'#231#227'o'
      TabOrder = 4
      OnClick = btnCarregarDaSelecaoClick
    end
    object btnCarregarArquivo: TButton
      Left = 363
      Top = 10
      Width = 107
      Height = 25
      Caption = 'Carregar Arquivo'
      TabOrder = 5
      OnClick = btnCarregarArquivoClick
    end
  end
  object edtMatriculaNome: TEdit
    Left = 477
    Top = 45
    Width = 390
    Height = 21
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentColor = True
    ParentFont = False
    ReadOnly = True
    TabOrder = 2
  end
  object btnCopiar: TButton
    Left = 886
    Top = 45
    Width = 38
    Height = 22
    Hint = 'Copiar nome para '#225'rea de transefer'
    Caption = 'Copiar'
    ParentShowHint = False
    ShowHint = True
    TabOrder = 3
    OnClick = btnCopiarClick
  end
  object mmoObs: TMemo
    Left = 32
    Top = 280
    Width = 401
    Height = 233
    Lines.Strings = (
      'mmoObs')
    TabOrder = 5
    Visible = False
  end
  object gridNomes: TStringGrid
    Left = 0
    Top = 41
    Width = 471
    Height = 604
    ColCount = 4
    DefaultRowHeight = 15
    FixedColor = clAppWorkSpace
    FixedCols = 0
    Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goDrawFocusSelected, goRowSelect, goFixedHotTrack]
    TabOrder = 1
    OnClick = gridNomesClick
    ColWidths = (
      17
      371
      64
      64)
  end
end
