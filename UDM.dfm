object DM: TDM
  OnCreate = DataModuleCreate
  OnDestroy = DataModuleDestroy
  Height = 549
  Width = 612
  object nxSession: TnxSession
    ServerEngine = nxServer
    Left = 32
    Top = 27
  end
  object nxDatabase: TnxDatabase
    Session = nxSession
    AliasPath = 'D:\Projetos\VersionadosGIT\ContribNacionais\Win32\Debug\Database'
    Left = 32
    Top = 171
  end
  object nxServer: TnxServerEngine
    SqlEngine = nxSqlEngine
    ServerName = ''
    Options = []
    TableExtension = 'nx1'
    Left = 32
    Top = 251
  end
  object nxTransactionContext: TnxTransContext
    Session = nxSession
    Left = 32
    Top = 99
  end
  object nxSqlEngine: TnxSqlEngine
    ActiveDesigntime = True
    StmtLogging = False
    StmtLogTableName = 'QueryLog'
    UseFieldCache = False
    Left = 32
    Top = 331
  end
  object nxQuery: TnxQuery
    Database = nxDatabase
    SQL.Strings = (
      'SELECT MAX(ID_CONTRIB) MaxIdPessoa FROM CONTRIBUINTES')
    Left = 32
    Top = 419
  end
  object nxtblContribuintes: TnxTable
    Database = nxDatabase
    AfterInsert = nxtblContribuintesAfterInsert
    BeforePost = nxtblContribuintesBeforePost
    TableName = 'Contribuintes'
    Left = 200
    Top = 16
    object nxtblContribuintesREC_ID: TUnsignedAutoIncField
      FieldName = 'REC_ID'
    end
    object nxtblContribuintesID_CONTRIB: TSmallintField
      FieldName = 'ID_CONTRIB'
    end
    object nxtblContribuintesCPF: TFloatField
      FieldName = 'CPF'
      OnChange = nxtblContribuintesCPFChange
    end
    object nxtblContribuintesNOME: TWideStringField
      FieldName = 'NOME'
      OnChange = nxtblContribuintesNOMEChange
      Size = 50
    end
    object nxtblContribuintesEMAIL: TWideStringField
      FieldName = 'EMAIL'
      Size = 50
    end
    object nxtblContribuintesTELEFONE: TWideStringField
      FieldName = 'TELEFONE'
      OnChange = nxtblContribuintesTELEFONEChange
      Size = 50
    end
    object nxtblContribuintesRESULTADO: TWideStringField
      FieldName = 'RESULTADO'
      Size = 100
    end
    object nxtblContribuintesOBS: TWideStringField
      FieldName = 'OBS'
      Size = 500
    end
    object nxtblContribuintesTAG: TnxStringField
      FieldName = 'TAG'
      Size = 10
    end
    object nxtblContribuintesDT_CANCEL: TDateField
      FieldName = 'DT_CANCEL'
    end
    object nxtblContribuintesDT_ULT_CONTRIB: TDateField
      FieldName = 'DT_ULT_CONTRIB'
    end
    object nxtblContribuintesID_REGIONAL: TSmallintField
      FieldName = 'ID_REGIONAL'
    end
    object nxtblContribuintesREGIONAL: TWideStringField
      FieldName = 'REGIONAL'
      Size = 30
    end
    object nxtblContribuintesID_STATUS: TSmallintField
      FieldName = 'ID_STATUS'
    end
    object nxtblContribuintesSTATUS: TnxStringField
      FieldName = 'STATUS'
      Size = 10
    end
    object nxtblContribuintesID_TIPO_PAG: TSmallintField
      FieldName = 'ID_TIPO_PAG'
    end
    object nxtblContribuintesTIPO_PAG: TnxStringField
      FieldName = 'TIPO_PAG'
    end
    object nxtblContribuintesMARK: TnxStringField
      FieldName = 'MARK'
      Size = 10
    end
    object fldContribuintesIND_RECEBIDO: TBooleanField
      Alignment = taCenter
      DisplayLabel = 'Recebido'
      FieldName = 'IND_RECEBIDO'
      DisplayValues = 'Sim'
    end
    object fldContribuintesIND_LIDO: TBooleanField
      Alignment = taCenter
      DisplayLabel = 'Lido'
      FieldName = 'IND_LIDO'
      DisplayValues = 'Sim'
    end
    object fldContribuintesIND_RESPONDIDO: TBooleanField
      Alignment = taCenter
      DisplayLabel = 'Respondido'
      FieldName = 'IND_RESPONDIDO'
      DisplayValues = 'Sim'
    end
    object fldContribuintesIND_PAGO: TBooleanField
      DisplayLabel = 'Pago'
      FieldName = 'IND_PAGO'
      DisplayValues = 'Sim;N'#227'o'
    end
    object strngfldContribuintesRESPOSTA: TWideStringField
      FieldName = 'RESPOSTA'
      Size = 40
    end
    object strngfldContribuintesENCAMINHAMENTO: TWideStringField
      FieldName = 'ENCAMINHAMENTO'
      Size = 40
    end
    object fldContribuintesVALOR_CONTRIB: TFloatField
      DisplayLabel = 'Vlr.Contrib.'
      FieldName = 'VALOR_CONTRIB'
      DisplayFormat = '###,##0.00'
    end
    object strngfldContribuintesNOME_SEM_ACENTO: TWideStringField
      FieldName = 'NOME_SEM_ACENTO'
      Size = 50
    end
    object fldContribuintesMES_0: TFloatField
      FieldName = 'MES_0'
      DisplayFormat = '#,##0.00;-#,##0.00;'#39'-'#39
    end
    object fldContribuintesMES_1: TFloatField
      FieldName = 'MES_1'
      DisplayFormat = '#,##0.00;-#,##0.00;'#39'-'#39
    end
    object fldContribuintesMES_2: TFloatField
      FieldName = 'MES_2'
      DisplayFormat = '#,##0.00;-#,##0.00;'#39'-'#39
    end
    object fldContribuintesMES_3: TFloatField
      FieldName = 'MES_3'
      DisplayFormat = '#,##0.00;-#,##0.00;'#39'-'#39
    end
    object fldContribuintesMES_4: TFloatField
      FieldName = 'MES_4'
      DisplayFormat = '#,##0.00;-#,##0.00;'#39'-'#39
    end
    object fldContribuintesMES_5: TFloatField
      FieldName = 'MES_5'
      DisplayFormat = '#,##0.00;-#,##0.00;'#39'-'#39
    end
    object fldContribuintesMES_6: TFloatField
      FieldName = 'MES_6'
      DisplayFormat = '#,##0.00;-#,##0.00;'#39'-'#39
    end
    object fldContribuintesMES_7: TFloatField
      FieldName = 'MES_7'
      DisplayFormat = '#,##0.00;-#,##0.00;'#39'-'#39
    end
    object fldContribuintesMES_8: TFloatField
      FieldName = 'MES_8'
      DisplayFormat = '#,##0.00;-#,##0.00;'#39'-'#39
    end
    object fldContribuintesMES_9: TFloatField
      FieldName = 'MES_9'
      DisplayFormat = '#,##0.00;-#,##0.00;'#39'-'#39
    end
    object fldContribuintesMES_10: TFloatField
      FieldName = 'MES_10'
      DisplayFormat = '#,##0.00;-#,##0.00;'#39'-'#39
    end
    object fldContribuintesMES_11: TFloatField
      FieldName = 'MES_11'
      DisplayFormat = '#,##0.00;-#,##0.00;'#39'-'#39
    end
  end
  object dsContribuintes: TDataSource
    AutoEdit = False
    DataSet = nxtblContribuintes
    Left = 304
    Top = 16
  end
  object nxtblContribuicoes: TnxTable
    Database = nxDatabase
    TableName = 'CONTRIBUICOES'
    IndexFieldNames = 'ID_CONTRIB;MES_ANO;NUMERO'
    Left = 200
    Top = 192
    object nxtblContribuicoesID_REC: TUnsignedAutoIncField
      FieldName = 'ID_REC'
    end
    object nxtblContribuicoesID_CONTRIB: TSmallintField
      FieldName = 'ID_CONTRIB'
    end
    object nxtblContribuicoesMES_ANO: TDateTimeField
      Alignment = taRightJustify
      FieldName = 'MES_ANO'
      DisplayFormat = 'mmmm/yyyy'
    end
    object nxtblContribuicoesVALOR: TFloatField
      FieldName = 'VALOR'
      DisplayFormat = '###,##0.00'
    end
  end
  object dsContribuicoes: TDataSource
    DataSet = nxtblContribuicoes
    Left = 304
    Top = 192
  end
  object nxtblRegionais: TnxTable
    Database = nxDatabase
    TableName = 'REGIONAIS'
    Left = 200
    Top = 96
    object nxtblRegionaisID_REGIONAL: TSmallintField
      FieldName = 'ID_REGIONAL'
    end
    object nxtblRegionaisREGIONAL: TnxStringField
      FieldName = 'REGIONAL'
    end
  end
  object dslRegionais: TDataSource
    DataSet = nxtblRegionais
    Left = 304
    Top = 96
  end
  object nxtblTiposPag: TnxTable
    Database = nxDatabase
    TableName = 'TIPOS_PAG'
    Left = 192
    Top = 296
    object nxtblTiposPagID_TIPO_PAG: TSmallintField
      FieldName = 'ID_TIPO_PAG'
    end
    object nxtblTiposPagTIPO_PAG: TWideStringField
      FieldName = 'TIPO_PAG'
    end
  end
  object dsTiposPag: TDataSource
    DataSet = nxtblTiposPag
    Left = 296
    Top = 296
  end
  object nxtblTiposStatus: TnxTable
    Database = nxDatabase
    TableName = 'TIPOS_STATUS'
    Left = 192
    Top = 384
    object nxtblTiposStatusID_STATUS: TUnsignedAutoIncField
      FieldName = 'ID_STATUS'
    end
    object nxtblTiposStatusSTATUS: TnxStringField
      FieldName = 'STATUS'
      Size = 10
    end
  end
  object dsTiposStatus: TDataSource
    DataSet = nxtblTiposStatus
    Left = 296
    Top = 384
  end
  object cdsContribuintes: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspContribuintes'
    Left = 496
    Top = 128
  end
  object dspContribuintes: TDataSetProvider
    DataSet = nxtblContribuintes
    Left = 496
    Top = 200
  end
  object nxtblHistoricoContato: TnxTable
    Database = nxDatabase
    TableName = 'HISTORICO_CONTATO'
    Left = 192
    Top = 456
    object nxtblHistoricoContatoID_CONTRIB: TSmallintField
      FieldName = 'ID_CONTRIB'
      Required = True
    end
    object nxtblHistoricoContatoDT_CONTATO: TDateTimeField
      FieldName = 'DT_CONTATO'
      Required = True
    end
    object nxtblHistoricoContatoTIPO: TnxStringField
      FieldName = 'TIPO'
      Required = True
      FixedChar = True
      Size = 5
    end
    object strngfldHistoricoContatoDESCRICAO: TWideStringField
      FieldName = 'DESCRICAO'
      Required = True
    end
  end
  object dsHistoricoContato: TDataSource
    DataSet = nxtblHistoricoContato
    Left = 296
    Top = 456
  end
end
