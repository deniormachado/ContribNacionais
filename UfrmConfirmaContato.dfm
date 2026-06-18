object frmConfirmaContato: TfrmConfirmaContato
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = 'Confirmar Contato - WhatsApp'
  ClientHeight = 420
  ClientWidth = 500
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poScreenCenter
  OnCreate = FormCreate
  TextHeight = 13
  object pnlTop: TPanel
    Left = 0
    Top = 0
    Width = 500
    Height = 89
    Align = alTop
    BevelOuter = bvNone
    Color = clWhite
    ParentBackground = False
    TabOrder = 0
    object lblTitulo: TLabel
      Left = 16
      Top = 16
      Width = 219
      Height = 16
      Caption = 'Localize a conversa no WhatsApp'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lblTelefone: TLabel
      Left = 16
      Top = 40
      Width = 46
      Height = 13
      Caption = 'Telefone:'
    end
    object lblNome: TLabel
      Left = 16
      Top = 59
      Width = 31
      Height = 13
      Caption = 'Nome:'
    end
  end
  object pnlPesquisa: TPanel
    Left = 0
    Top = 89
    Width = 500
    Height = 268
    Align = alClient
    BevelOuter = bvNone
    TabOrder = 1
    object Bevel1: TBevel
      Left = 0
      Top = 0
      Width = 500
      Height = 2
      Align = alTop
      Shape = bsTopLine
    end
    object lblInfoPesquisa: TLabel
      Left = 16
      Top = 208
      Width = 59
      Height = 13
      Caption = 'Pesquisar'#225': '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object rgTipoPesquisa: TRadioGroup
      Left = 16
      Top = 16
      Width = 468
      Height = 129
      Caption = ' Tipo de Pesquisa '
      ItemIndex = 1
      Items.Strings = (
        #218'ltimos 9 d'#237'gitos (com DDD)'
        #218'ltimos 8 d'#237'gitos (sem DDD)'
        'Nome do contato'
        'Personalizado (digite abaixo)')
      TabOrder = 0
      OnClick = rgTipoPesquisaClick
    end
    object edtPesquisa: TEdit
      Left = 16
      Top = 227
      Width = 468
      Height = 21
      TabOrder = 2
    end
    object btnPesquisar: TButton
      Left = 16
      Top = 159
      Width = 468
      Height = 33
      Caption = 'Pesquisar no WhatsApp'
      TabOrder = 1
      OnClick = btnPesquisarClick
    end
  end
  object pnlBottom: TPanel
    Left = 0
    Top = 357
    Width = 500
    Height = 63
    Align = alBottom
    BevelOuter = bvNone
    TabOrder = 2
    object btnProsseguir: TButton
      Left = 264
      Top = 16
      Width = 110
      Height = 33
      Caption = 'Prosseguir'
      Default = True
      ModalResult = 1
      TabOrder = 0
      OnClick = btnProsseguirClick
    end
    object btnCancelar: TButton
      Left = 380
      Top = 16
      Width = 104
      Height = 33
      Cancel = True
      Caption = 'Cancelar'
      ModalResult = 2
      TabOrder = 1
      OnClick = btnCancelarClick
    end
  end
end
