inherited frmrelatoriofinanceirovendas: Tfrmrelatoriofinanceirovendas
  Caption = 'Financeiro Vendas'
  Position = poScreenCenter
  StyleElements = [seFont, seClient, seBorder]
  OnCreate = FormCreate
  TextHeight = 15
  inherited fdqryGeneric: TFDQuery
    SQL.Strings = (
      'SELECT V.NUMVENDA, '
      'V.DATAVENDA, '
      'C.NOMECLI, '
      'V.TOTALVENDA, '
      'CR.DATAEMISSAO, '
      'CR.DATAVENCIMENTO, '
      'CR.VALORORIGINAL, '
      'CR.VALORRECEBIDO, '
      'CR.SALDO, '
      'CR.STATUS '
      'FROM VENDAS V '
      'INNER JOIN CLIENTES C ON C.CODIGOCLI = V.CODIGOCLI '
      'LEFT JOIN FIN_CONTAS_RECEBER CR ON CR.NUMVENDA = V.NUMVENDA '
      'WHERE CR.STATUS = '#39'Quitado'#39)
  end
  inherited ppReportRelatorio: TppReport
    DataPipelineName = 'ppDBPipelineBD'
    inherited ppHeaderBand1: TppHeaderBand
      inherited plbl1: TppLabel [0]
      end
      inherited plbl2: TppLabel [1]
      end
      inherited plbl4: TppLabel [2]
      end
      inherited plbl5: TppLabel [3]
      end
      inherited plbl6: TppLabel [4]
      end
      inherited plbl7: TppLabel [5]
      end
      inherited plbl8: TppLabel [6]
      end
      inherited plbl9: TppLabel [7]
      end
      inherited ppLine1: TppLine [8]
      end
      inherited ppLabel2: TppLabel [9]
      end
      inherited ppLabel3: TppLabel [10]
      end
      inherited ppLabel1: TppLabel [11]
        Caption = 'Financeiro de Vendas'
        mmLeft = 99219
        mmWidth = 93133
      end
    end
    inherited ppDetailBand1: TppDetailBand
      inherited pdbtxtNUMVENDA: TppDBText
        DataPipelineName = 'ppDBPipelineBD'
      end
      inherited pdbtxtNOMECLI: TppDBText
        DataPipelineName = 'ppDBPipelineBD'
      end
      inherited pdbtxtDATAVENDA: TppDBText
        DataPipelineName = 'ppDBPipelineBD'
      end
      inherited pdbtxtDATAEMISSAO: TppDBText
        DataPipelineName = 'ppDBPipelineBD'
      end
      inherited pdbtxtDATAVENCIMENTO: TppDBText
        DataPipelineName = 'ppDBPipelineBD'
      end
      inherited pdbtxtTOTALVENDA: TppDBText
        DataPipelineName = 'ppDBPipelineBD'
      end
      inherited pdbtxtVALORRECEBIDO: TppDBText
        DataPipelineName = 'ppDBPipelineBD'
      end
      inherited pdbtxtSTATUS: TppDBText
        DataPipelineName = 'ppDBPipelineBD'
      end
      inherited ppDBText1: TppDBText
        DataPipelineName = 'ppDBPipelineBD'
      end
      inherited ppDBText2: TppDBText
        DataPipelineName = 'ppDBPipelineBD'
      end
    end
  end
end
