object frmgrafico: Tfrmgrafico
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  Caption = 'Gr'#225'fico'
  ClientHeight = 375
  ClientWidth = 680
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  TextHeight = 15
  object dbchatovf: TDBChart
    Left = 0
    Top = 0
    Width = 680
    Height = 375
    Align = alClient
    TabOrder = 0
    DefaultCanvas = 'TGDIPlusCanvas'
    ColorPaletteIndex = 13
    object Series1: TBarSeries
      Marks.OnTop = True
      XValues.Name = 'X'
      XValues.Order = loAscending
      YValues.Name = 'Bar'
      YValues.Order = loNone
    end
  end
  object dstConsulta: TDataSource
    DataSet = fdqryGeneric
    Left = 552
    Top = 169
  end
  object fdConexao: TFDConnection
    Params.Strings = (
      'Database=C:\CartSys\Data\CARTSYSERPVENDAS.FDB'
      'User_Name=SYSDBA'
      'Password=adm123'
      'DriverID=FB')
    Connected = True
    LoginPrompt = False
    Left = 552
    Top = 57
  end
  object fdqryGeneric: TFDQuery
    Connection = fdConexao
    SQL.Strings = (
      '')
    Left = 552
    Top = 113
  end
end
