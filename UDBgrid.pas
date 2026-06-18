unit UDBgrid;

interface
uses
  Winapi.Messages, Winapi.Windows, Vcl.DBGrids;

type
  TDBGrid = class(VCL.DBGrids.TDBGrid)
    procedure WMVScroll(var Msg: TWMVScroll); message WM_VSCROLL;
  end;

implementation

procedure TDBGrid.WMVScroll(var Msg: TWMVScroll);
begin
  case Msg.ScrollCode of
    SB_PAGEUP : Msg.ScroLlcode := SB_LINEUP;
    SB_PAGEDOWN : Msg.ScroLlcode := SB_LINEDOWN;
  end;
  inherited; // to keep the expected behavior
end;


end.
