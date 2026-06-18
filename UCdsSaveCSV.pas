unit UCdsSaveCSV;

interface

uses
  Classes, ComCtrls, Types, SysUtils, Datasnap.DBClient, Data.DB, Vcl.DBGrids;

var
  Bairro, Municipio: string;

procedure CdsSaveToFile(cds: TClientDataSet; const FileName: string; listaCampos, listaTitulos: TStringList; DisableControls: boolean = True); overload;
procedure SaveView(dbgrd: TDBgrid; pFileName: string);


implementation



procedure AddTextToLine(var Line: string; const Text: string);
begin
  Line := Line + Text + #9;
end;

procedure MoveCompletedLineToList(const Strings: TStringList; var Line: string);
begin
  if Length(Line) > 0 then
    Strings.Add(System.Copy(Line, 1, Length(Line)-1));//remove trailing tab
  Line := '';
end;


procedure CdsSaveToFile(cds: TClientDataSet; const FileName: string; listaCampos, listaTitulos: TStringList; DisableControls: boolean = True);
var
  Strings: TStringList;
  LatestLine: string;

  function CampoNaLista(Index: integer): boolean;
  begin
    Result := False;
    for var i := listaCampos.Count - 1 downto 0 do
      if UpperCase(cds.Fields[Index].FieldName) = listaCampos[i] then
      begin
        Result := True;
        Break;
      end;
  end;

begin
  LatestLine := '';

  Strings := TStringList.Create;
  try
    if DisableControls then
      cds.DisableControls;

    cds.First;

    for var j := 0 to cds.FieldCount-1 do
      if ((listaCampos <> nil) and CampoNaLista(j)) or (listaCampos = nil) then
        if listaTitulos <> nil then
          AddTextToLine(LatestLine, listaTitulos[j])
        else
          AddTextToLine(LatestLine, cds.Fields[j].FieldName);

    MoveCompletedLineToList(Strings, LatestLine);

    while not cds.Eof do
    begin
      for var j := 0 to cds.FieldCount-1 do
      if ((listaCampos <> nil) and CampoNaLista(j)) or (listaCampos = nil) then
        AddTextToLine(LatestLine, cds.Fields[j].DisplayText);

      MoveCompletedLineToList(Strings, LatestLine);
      cds.Next;
    end;
    Strings.SaveToFile(FileName, TEncoding.UTF8);
  finally
    Strings.Free;
    if DisableControls then
      cds.EnableControls;
  end;
end;


function BuscaEmpresa(pCodEmpresa: integer; cdsEmpresa: TClientDataSet): string;
begin
  Result := '';
  with cdsEmpresa do
    if Locate('Cod_Empresa', pCodEmpresa, []) then
      Result := FieldByName('Nome_Empresa').AsString;
end;

procedure SaveView(dbgrd: TDBgrid; pFileName: string);
var
  slView, slColunas: TStringList;
  Dataset: TDataset;
begin
  slView    := TStringList.Create;
  slColunas := TStringList.Create;
  Dataset := dbgrd.DataSource.DataSet;
  try
    slColunas.Clear;
    for var i := 0 to dbgrd.Columns.Count - 1 do
      if dbgrd.Columns[i].Visible then
        slColunas.Add(dbgrd.Columns[i].Title.Caption);

    slView.Add(slColunas.CommaText);

    Dataset.First;
    while not Dataset.Eof do
    begin
      slColunas.Clear;
      for var i := 0 to dbgrd.Columns.Count - 1 do
        if dbgrd.Columns[i].Visible then
          slColunas.Add(dbgrd.Columns[i].Field.DisplayText);

      slView.Add(slColunas.CommaText);
      Dataset.Next;
    end;

    slView.SaveToFile(pFileName);
  finally
    slView.Free;
    slColunas.Free;
  end;
 end;


end.
