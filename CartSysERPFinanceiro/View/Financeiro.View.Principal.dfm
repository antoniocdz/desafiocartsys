object frmPrincipal: TfrmPrincipal
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'Financeiro'
  ClientHeight = 550
  ClientWidth = 884
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  KeyPreview = True
  Menu = mMenu
  Position = poScreenCenter
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 15
  object DBChartInfoVendas: TDBChart
    Left = 0
    Top = 0
    Width = 884
    Height = 550
    Title.Text.Strings = (
      'Informa'#231#245'es de Vendas')
    Legend.LegendStyle = lsValues
    Legend.Visible = False
    Align = alClient
    TabOrder = 0
    DefaultCanvas = 'TGDIPlusCanvas'
    ColorPaletteIndex = 13
    object bargraficoSeries: TBarSeries
      ColorEachPoint = True
      Marks.Style = smsLabel
      Marks.Callout.Length = 8
      Marks.OnTop = True
      Marks.Tail.Margin = 2
      DataSource = fdqryGeneric
      XLabelsSource = 'NOMECLI'
      XValues.Name = 'X'
      XValues.Order = loAscending
      XValues.ValueSource = 'VALORRECEBIDO'
      YValues.Name = 'Bar'
      YValues.Order = loNone
      YValues.ValueSource = 'SALDO'
    end
  end
  object mMenu: TMainMenu
    Left = 216
    Top = 16
    object Relatorio1: TMenuItem
      Caption = '&Relat'#243'rio'
      object FinanceirodasVendas1: TMenuItem
        Caption = 'Financeiro das Vendas'
        OnClick = FinanceirodasVendas1Click
      end
    end
    object Grficos1: TMenuItem
      Caption = '&Gr'#225'ficos'
      object Ordensdevendasfinalizadas1: TMenuItem
        Caption = 'Ordens de vendas finalizadas'
        OnClick = Ordensdevendasfinalizadas1Click
      end
      object Ordensdevendaspendentes1: TMenuItem
        Caption = 'Ordens de vendas pendentes'
        OnClick = Ordensdevendaspendentes1Click
      end
    end
    object Consulta1: TMenuItem
      Caption = 'C&onsulta'
      object IinformaesFinanceiras1: TMenuItem
        Caption = 'Iinforma'#231#245'es Financeiras'
        OnClick = IinformaesFinanceiras1Click
      end
    end
    object Sair1: TMenuItem
      Caption = '&Sair'
      OnClick = Sair1Click
    end
  end
  object dstConsulta: TDataSource
    DataSet = fdqryGeneric
    Left = 456
    Top = 169
  end
  object fdqryGeneric: TFDQuery
    Active = True
    Connection = fdConexao
    SQL.Strings = (
      'SELECT'
      '      CR.NUMVENDA,'
      '      C.NOMECLI,'
      '      CR.DATAEMISSAO,'
      '      CR.DATAVENCIMENTO,'
      '      CR.VALORORIGINAL,'
      '      CR.VALORRECEBIDO,'
      '      CR.SALDO,'
      '      CR.STATUS'
      'FROM FIN_CONTAS_RECEBER CR'
      'INNER JOIN CLIENTES C'
      'ON C.CODIGOCLI = CR.CODIGOCLI')
    Left = 448
    Top = 113
  end
  object fdConexao: TFDConnection
    Params.Strings = (
      'Database=C:\CartSys\Data\CARTSYSERPVENDAS.FDB'
      'User_Name=SYSDBA'
      'Password=adm123'
      'DriverID=FB')
    Connected = True
    LoginPrompt = False
    Left = 448
    Top = 57
  end
end
