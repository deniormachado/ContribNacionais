object frmTotais: TfrmTotais
  Left = 0
  Top = 0
  Caption = 'Totais'
  ClientHeight = 221
  ClientWidth = 334
  Color = clWindow
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poDesktopCenter
  DesignSize = (
    334
    221)
  TextHeight = 13
  object lvTotais: TListView
    Left = 8
    Top = 8
    Width = 312
    Height = 205
    Anchors = [akLeft, akTop, akRight, akBottom]
    BevelInner = bvNone
    BevelOuter = bvNone
    BorderStyle = bsNone
    Columns = <
      item
        Width = 100
      end
      item
        Alignment = taRightJustify
        Caption = 'Agendas'
        Width = 70
      end
      item
        Alignment = taRightJustify
        Caption = 'Cadernos'
        Width = 70
      end
      item
        Alignment = taRightJustify
        Caption = 'Total'
        Width = 70
      end>
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Consolas'
    Font.Style = []
    Items.ItemData = {
      05650000000100000000000000FFFFFFFFFFFFFFFF03000000FFFFFFFF000000
      0000092D002D002D002D002D002D002D002D002D00E85F2E2C092D002D002D00
      2D002D002D002D002D002D00D8D02D2C092D002D002D002D002D002D002D002D
      002D00F8C82D2CFFFFFFFFFFFF}
    ParentFont = False
    TabOrder = 0
    ViewStyle = vsReport
    ExplicitWidth = 295
    ExplicitHeight = 381
  end
end
