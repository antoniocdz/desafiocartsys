inherited frmgraficoovf: Tfrmgraficoovf
  Caption = 'Ordens de vendas finalizadas'
  StyleElements = [seFont, seClient, seBorder]
  OnCreate = FormCreate
  TextHeight = 15
  inherited fdqryGeneric: TFDQuery
    SQL.Strings = (
      'SELECT'
      '    CAST(V.DATAVENDA AS DATE) DATA,'
      '    COUNT(DISTINCT V.NUMVENDA) TOTAL'
      'FROM VENDAS V'
      'INNER JOIN VENDASITENS VI'
      'ON VI.NUMVENDA = V.NUMVENDA'
      'WHERE VI.STATUSVENDAS='#39'Efetivada'#39
      'GROUP BY CAST(V.DATAVENDA AS DATE)'
      'ORDER BY DATA;')
  end
end
