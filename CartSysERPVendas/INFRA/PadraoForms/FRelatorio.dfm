object frmrelatorio: Tfrmrelatorio
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  Caption = 'Relat'#243'rio Confirma'#231#227'o de Pedido'
  ClientHeight = 194
  ClientWidth = 859
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  TextHeight = 15
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 859
    Height = 65
    Align = alTop
    TabOrder = 0
    DesignSize = (
      859
      65)
    object lbdtemissaoi: TLabel
      Left = 11
      Top = 25
      Width = 107
      Height = 15
      Caption = 'Data Emissao Inicial:'
    end
    object lbdtemissaof: TLabel
      Left = 258
      Top = 25
      Width = 101
      Height = 15
      Caption = 'Data Emiss'#227'o Final:'
    end
    object dtDataInicial: TDateTimePicker
      Left = 124
      Top = 23
      Width = 118
      Height = 23
      Date = 44990.00000000000000000
      Format = 'dd/MM/yyyy'
      Time = 44990.00000000000000000
      MaxDate = 80355.99998842593000000
      MinDate = 2.00000000000000000
      TabOrder = 0
    end
    object dtDataFinal: TDateTimePicker
      Left = 365
      Top = 23
      Width = 118
      Height = 23
      Date = 44990.00000000000000000
      Format = 'dd/MM/yyyy'
      Time = 44990.00000000000000000
      MaxDate = 80355.99998842593000000
      MinDate = 2.00000000000000000
      TabOrder = 1
    end
    object btnpesquisar: TBitBtn
      Left = 496
      Top = 21
      Width = 83
      Height = 25
      Caption = '&Imprimir'
      TabOrder = 2
    end
    object btnSair: TBitBtn
      Left = 599
      Top = 21
      Width = 75
      Height = 25
      Anchors = [akTop, akRight]
      Caption = '&Sair'
      Glyph.Data = {
        36030000424D3603000000000000360000002800000010000000100000000100
        18000000000000030000120B0000120B00000000000000000000FF00FF244E6E
        0A6B9BA6B2F19FA4DAA29CBFAD9BAAB69E9EB69E9EB69F9FB69F9FB69F9FB69F
        9F3C9DBE244E6EFF00FFFF00FF244E6E0A6B9B95AAFC8199FC6F8BFC5D7DFC56
        72F06272D47A79B899879CAB9090AB90903FA0BF244E6EFF00FFFF00FF244E6E
        0A6B9B849CFC728DFC607FFC4E71FC3C62FC2A54FC1745FC0A3AFAA08181A081
        8142A3C1244E6EFF00FFFF00FF244E6E0D6E9D7490FC6282FC5074FC3E64FC2C
        56FC1A48FC0A3BFC0A34F095727295727245A6C2244E6EFF00FFFF00FF244E6E
        10719F6684FC5475FC4267FC3059FC1E4AFC0C3CFC0A36F20A2FE58963638963
        6348A9C4244E6EFF00FFFF00FF244E6E1374A15778FC4569FC335BFC214DFC0F
        3EFC0A37F40A2FE60A2ADA7E54547E54544BACC6244E6EFF00FFFF00FF244E6E
        1575A3486CFC365EFC244FFC1240FC0A37F50A31E80A2ADC0A24D07446467446
        464EAEC8244E6EFF00FFFF00FF244E6E1778A53960FC2751FC1543FC0A38F70A
        32EA0A2BDE0A7ED80AA0E16A3C3C6B3B3B50B1CA244E6EFF00FFFF00FF244E6E
        1A7BA72A54FC1744FC0A39F90A33ED0A2CE00A27D30B91EA4DC9F3693D3E6B3B
        3B53B4CC244E6EFF00FFFF00FF244E6E1D7EA91947FC0A3AFB0A34EF0A2DE30A
        28D50A21C90A1BBD0A15B06B3B3B6B3B3B56B7CE244E6EFF00FFFF00FF244E6E
        2081AB0A3BFC0A35F10A2EE40A29D80A22CB0A1CBF0A16B20A0EA56B3B3B6B3B
        3B59BAD0244E6EFF00FFFF00FF244E6E2384AC0A36F30A2FE60A2ADA0A23CE0A
        1DC00A15B10A0FA40A0A9B6B3B3B6B3B3B5CBDD1244E6EFF00FFFF00FF244E6E
        2687AE0A31E80A2ADC0A24D00A1BBE0A13AD0A0EA30A0A9C0A0A9B6B3B3B6B3B
        3B5EBFD3244E6EFF00FFFF00FF244E6E2989B00A2BDE0A21C90A17B40A11AA0A
        0EA20A0B9C0A0A9B0A0A9B6B3B3B6B3B3B61C1D5244E6EFF00FFFF00FF244E6E
        2B8CB23192B53697B93C9CBC3FA0BF45A6C24AABC64FB0C954B5CD59BAD15FBF
        D363C4D7244E6EFF00FFFF00FF244E6E244E6E244E6E244E6E244E6E244E6E24
        4E6E244E6E244E6E244E6E244E6E244E6E244E6E244E6EFF00FF}
      ModalResult = 8
      TabOrder = 3
    end
  end
  object ppDBPipelineBD: TppDBPipeline
    DataSource = dstConsulta
    UserName = 'DBPipelineBancoDados'
    Left = 592
    Top = 88
  end
  object FDCenexao: TFDConnection
    Params.Strings = (
      'Database=C:\CartSys\Data\CARTSYSERPVENDAS.FDB'
      'User_Name=SYSDBA'
      'Password=adm123'
      'DriverID=FB')
    Connected = True
    LoginPrompt = False
    Left = 696
    Top = 72
  end
  object dstConsulta: TDataSource
    DataSet = fdqryGeneric
    Left = 768
    Top = 89
  end
  object fdqryGeneric: TFDQuery
    Connection = FDCenexao
    SQL.Strings = (
      '')
    Left = 712
    Top = 81
  end
  object ppReportRelatorio: TppReport
    AutoStop = False
    DataPipeline = ppDBPipelineBD
    PrinterSetup.BinName = 'Default'
    PrinterSetup.DocumentName = 'Report'
    PrinterSetup.Orientation = poLandscape
    PrinterSetup.PaperName = 'A4'
    PrinterSetup.PrinterName = 'Default'
    PrinterSetup.SaveDeviceSettings = False
    PrinterSetup.mmMarginBottom = 2540
    PrinterSetup.mmMarginLeft = 2540
    PrinterSetup.mmMarginRight = 2540
    PrinterSetup.mmMarginTop = 2540
    PrinterSetup.mmPaperHeight = 210000
    PrinterSetup.mmPaperWidth = 297000
    PrinterSetup.PaperSize = 9
    AllowPrintToArchive = True
    ArchiveFileName = '($MyDocuments)\ReportArchive.raf'
    DeviceType = 'Screen'
    DefaultFileDeviceType = 'PDF'
    EmailSettings.ReportFormat = 'PDF'
    EmailSettings.ConnectionSettings.MailService = 'SMTP'
    EmailSettings.ConnectionSettings.WebMail.GmailSettings.OAuth2.AuthStorage = [oasAccessToken, oasRefreshToken, oasEncryptTokens]
    EmailSettings.ConnectionSettings.WebMail.GmailSettings.OAuth2.RedirectURI = 'http://localhost'
    EmailSettings.ConnectionSettings.WebMail.GmailSettings.OAuth2.RedirectPort = 0
    EmailSettings.ConnectionSettings.WebMail.GmailSettings.OAuth2.RefreshTokenLifeSpan = 365
    EmailSettings.ConnectionSettings.WebMail.Outlook365Settings.OAuth2.AuthStorage = [oasAccessToken, oasRefreshToken, oasEncryptTokens]
    EmailSettings.ConnectionSettings.WebMail.Outlook365Settings.OAuth2.RedirectURI = 'http://localhost'
    EmailSettings.ConnectionSettings.WebMail.Outlook365Settings.OAuth2.RedirectPort = 0
    EmailSettings.ConnectionSettings.WebMail.Outlook365Settings.OAuth2.RefreshTokenLifeSpan = 365
    EmailSettings.ConnectionSettings.EnableMultiPlugin = False
    EmailSettings.ConnectionSettings.ConnectionStatusInfo = [csiStatusBar]
    LanguageID = 'Default'
    OnPreviewFormCreate = ppReportRelatorioPreviewFormCreate
    OpenFile = False
    OutlineSettings.CreateNode = True
    OutlineSettings.CreatePageNodes = True
    OutlineSettings.Enabled = True
    OutlineSettings.Visible = True
    ThumbnailSettings.Enabled = True
    ThumbnailSettings.Visible = True
    ThumbnailSettings.DeadSpace = 30
    ThumbnailSettings.PageHighlight.Width = 3
    ThumbnailSettings.ThumbnailSize = tsSmall
    PDFSettings.EmbedFontOptions = [efUseSubset]
    PDFSettings.EncryptSettings.AllowCopy = True
    PDFSettings.EncryptSettings.AllowInteract = True
    PDFSettings.EncryptSettings.AllowModify = True
    PDFSettings.EncryptSettings.AllowPrint = True
    PDFSettings.EncryptSettings.AllowExtract = True
    PDFSettings.EncryptSettings.AllowAssemble = True
    PDFSettings.EncryptSettings.AllowQualityPrint = True
    PDFSettings.EncryptSettings.Enabled = False
    PDFSettings.EncryptSettings.KeyLength = kl40Bit
    PDFSettings.EncryptSettings.EncryptionType = etRC4
    PDFSettings.DigitalSignatureSettings.SignPDF = False
    PDFSettings.FontEncoding = feAnsi
    PDFSettings.ImageCompressionLevel = 25
    PDFSettings.PDFAFormat = pafNone
    PDFSettings.Layers = False
    PDFSettings.Outline = False
    PreviewFormSettings.PageBorder.mmPadding = 0
    RTFSettings.AppName = 'ReportBuilder'
    RTFSettings.Author = 'ReportBuilder'
    RTFSettings.DefaultFont.Charset = DEFAULT_CHARSET
    RTFSettings.DefaultFont.Color = clWindowText
    RTFSettings.DefaultFont.Height = -13
    RTFSettings.DefaultFont.Name = 'Arial'
    RTFSettings.DefaultFont.Style = []
    RTFSettings.Title = 'Report'
    TextFileName = '($MyDocuments)\Report.pdf'
    TextSearchSettings.DefaultString = '<Texto a localizar>'
    TextSearchSettings.Enabled = True
    XLSSettings.AppName = 'ReportBuilder'
    XLSSettings.Author = 'ReportBuilder'
    XLSSettings.Subject = 'Report'
    XLSSettings.Title = 'Report'
    XLSSettings.WorksheetName = 'Report'
    CloudDriveSettings.DropBoxSettings.OAuth2.AuthStorage = [oasAccessToken, oasRefreshToken, oasEncryptTokens]
    CloudDriveSettings.DropBoxSettings.OAuth2.RedirectURI = 'http://localhost'
    CloudDriveSettings.DropBoxSettings.OAuth2.RedirectPort = 0
    CloudDriveSettings.DropBoxSettings.OAuth2.RefreshTokenLifeSpan = 365
    CloudDriveSettings.DropBoxSettings.DirectorySupport = True
    CloudDriveSettings.DropBoxSettings.SharedResources = True
    CloudDriveSettings.GoogleDriveSettings.OAuth2.AuthStorage = [oasAccessToken, oasRefreshToken, oasEncryptTokens]
    CloudDriveSettings.GoogleDriveSettings.OAuth2.RedirectURI = 'http://localhost'
    CloudDriveSettings.GoogleDriveSettings.OAuth2.RedirectPort = 0
    CloudDriveSettings.GoogleDriveSettings.OAuth2.RefreshTokenLifeSpan = 365
    CloudDriveSettings.GoogleDriveSettings.DirectorySupport = False
    CloudDriveSettings.GoogleDriveSettings.SharedResources = False
    CloudDriveSettings.OneDriveSettings.OAuth2.AuthStorage = [oasAccessToken, oasRefreshToken, oasEncryptTokens]
    CloudDriveSettings.OneDriveSettings.OAuth2.RedirectURI = 'http://localhost'
    CloudDriveSettings.OneDriveSettings.OAuth2.RedirectPort = 0
    CloudDriveSettings.OneDriveSettings.OAuth2.RefreshTokenLifeSpan = 365
    CloudDriveSettings.OneDriveSettings.DirectorySupport = True
    CloudDriveSettings.OneDriveSettings.SharedResources = True
    Left = 624
    Top = 96
    Version = '23.03'
    mmColumnWidth = 0
    DataPipelineName = 'ppDBPipelineBD'
    object ppHeaderBand1: TppHeaderBand
      Border.mmPadding = 0
      PrintHeight = phDynamic
      mmBottomOffset = 0
      mmHeight = 22754
      mmPrintPosition = 0
      object ppLabel1: TppLabel
        DesignLayer = ppDesignLayer1
        UserName = 'Label1'
        Border.mmPadding = 0
        Caption = 'Confirma'#231#227'o de Pedido'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 26
        Font.Style = [fsBold]
        FormFieldSettings.FormSubmitInfo.SubmitMethod = fstPost
        FormFieldSettings.FormFieldType = fftNone
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 10848
        mmLeft = 1323
        mmTop = 2910
        mmWidth = 289719
        BandType = 0
        LayerName = Foreground
      end
      object plbl1: TppLabel
        DesignLayer = ppDesignLayer1
        UserName = 'plbl1'
        AutoSize = False
        Border.mmPadding = 0
        Caption = 'NUM VENDA'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = []
        FormFieldSettings.FormSubmitInfo.SubmitMethod = fstPost
        FormFieldSettings.FormFieldType = fftNone
        Transparent = True
        mmHeight = 3704
        mmLeft = 1323
        mmTop = 17463
        mmWidth = 20902
        BandType = 0
        LayerName = Foreground
      end
      object plbl: TppLabel
        DesignLayer = ppDesignLayer1
        UserName = 'plbl'
        AutoSize = False
        Border.mmPadding = 0
        Caption = 'C'#211'D CLI'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = []
        FormFieldSettings.FormSubmitInfo.SubmitMethod = fstPost
        FormFieldSettings.FormFieldType = fftNone
        Transparent = True
        mmHeight = 3704
        mmLeft = 26194
        mmTop = 17463
        mmWidth = 16404
        BandType = 0
        LayerName = Foreground
      end
      object plbl2: TppLabel
        DesignLayer = ppDesignLayer1
        UserName = 'plbl2'
        AutoSize = False
        Border.mmPadding = 0
        Caption = 'NOME CLI'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = []
        FormFieldSettings.FormSubmitInfo.SubmitMethod = fstPost
        FormFieldSettings.FormFieldType = fftNone
        Transparent = True
        mmHeight = 3704
        mmLeft = 44450
        mmTop = 17463
        mmWidth = 19844
        BandType = 0
        LayerName = Foreground
      end
      object plbl3: TppLabel
        DesignLayer = ppDesignLayer1
        UserName = 'plbl3'
        AutoSize = False
        Border.mmPadding = 0
        Caption = 'CPF CLI'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = []
        FormFieldSettings.FormSubmitInfo.SubmitMethod = fstPost
        FormFieldSettings.FormFieldType = fftNone
        Transparent = True
        mmHeight = 3704
        mmLeft = 87048
        mmTop = 17463
        mmWidth = 16140
        BandType = 0
        LayerName = Foreground
      end
      object plbl4: TppLabel
        DesignLayer = ppDesignLayer1
        UserName = 'plbl4'
        AutoSize = False
        Border.mmPadding = 0
        Caption = 'DATAVENDA'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = []
        FormFieldSettings.FormSubmitInfo.SubmitMethod = fstPost
        FormFieldSettings.FormFieldType = fftNone
        Transparent = True
        mmHeight = 3704
        mmLeft = 114036
        mmTop = 17463
        mmWidth = 27252
        BandType = 0
        LayerName = Foreground
      end
      object plbl5: TppLabel
        DesignLayer = ppDesignLayer1
        UserName = 'plbl5'
        AutoSize = False
        Border.mmPadding = 0
        Caption = 'DATA EMISSAO'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = []
        FormFieldSettings.FormSubmitInfo.SubmitMethod = fstPost
        FormFieldSettings.FormFieldType = fftNone
        Transparent = True
        mmHeight = 3704
        mmLeft = 145786
        mmTop = 17463
        mmWidth = 24606
        BandType = 0
        LayerName = Foreground
      end
      object plbl6: TppLabel
        DesignLayer = ppDesignLayer1
        UserName = 'plbl6'
        AutoSize = False
        Border.mmPadding = 0
        Caption = 'DATA VENCIMENTO'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = []
        FormFieldSettings.FormSubmitInfo.SubmitMethod = fstPost
        FormFieldSettings.FormFieldType = fftNone
        Transparent = True
        mmHeight = 3704
        mmLeft = 173567
        mmTop = 17463
        mmWidth = 26723
        BandType = 0
        LayerName = Foreground
      end
      object plbl7: TppLabel
        DesignLayer = ppDesignLayer1
        UserName = 'plbl7'
        AutoSize = False
        Border.mmPadding = 0
        Caption = 'TOTALVENDA'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = []
        FormFieldSettings.FormSubmitInfo.SubmitMethod = fstPost
        FormFieldSettings.FormFieldType = fftNone
        Transparent = True
        mmHeight = 3704
        mmLeft = 230717
        mmTop = 17463
        mmWidth = 24342
        BandType = 0
        LayerName = Foreground
      end
      object plbl8: TppLabel
        DesignLayer = ppDesignLayer1
        UserName = 'plbl8'
        AutoSize = False
        Border.mmPadding = 0
        Caption = 'VALORRECEBIDO'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = []
        FormFieldSettings.FormSubmitInfo.SubmitMethod = fstPost
        FormFieldSettings.FormFieldType = fftNone
        Transparent = True
        mmHeight = 3704
        mmLeft = 203730
        mmTop = 17463
        mmWidth = 37306
        BandType = 0
        LayerName = Foreground
      end
      object plbl9: TppLabel
        DesignLayer = ppDesignLayer1
        UserName = 'plbl9'
        AutoSize = False
        Border.mmPadding = 0
        Caption = 'STATUS'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = []
        FormFieldSettings.FormSubmitInfo.SubmitMethod = fstPost
        FormFieldSettings.FormFieldType = fftNone
        Transparent = True
        mmHeight = 3704
        mmLeft = 259557
        mmTop = 17463
        mmWidth = 17463
        BandType = 0
        LayerName = Foreground
      end
      object ppLine1: TppLine
        DesignLayer = ppDesignLayer1
        UserName = 'Line1'
        Border.mmPadding = 0
        Weight = 1.00000000000000000
        mmHeight = 265
        mmLeft = 2381
        mmTop = 14023
        mmWidth = 288661
        BandType = 0
        LayerName = Foreground
      end
    end
    object ppDetailBand1: TppDetailBand
      Border.mmPadding = 0
      PrintHeight = phDynamic
      mmBottomOffset = 0
      mmHeight = 6879
      mmPrintPosition = 0
      object pdbtxtNUMVENDA: TppDBText
        DesignLayer = ppDesignLayer1
        UserName = 'pdbtxtNUMVENDA'
        Border.mmPadding = 0
        DataField = 'NUMVENDA'
        DataPipeline = ppDBPipelineBD
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = []
        ParentDataPipeline = False
        Transparent = True
        DataPipelineName = 'ppDBPipelineBD'
        mmHeight = 3704
        mmLeft = 1323
        mmTop = 529
        mmWidth = 16404
        BandType = 4
        LayerName = Foreground
      end
      object pdbtxtCODIGOCLI: TppDBText
        DesignLayer = ppDesignLayer1
        UserName = 'pdbtxtCODIGOCLI'
        Border.mmPadding = 0
        DataField = 'CODIGOCLI'
        DataPipeline = ppDBPipelineBD
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = []
        ParentDataPipeline = False
        Transparent = True
        DataPipelineName = 'ppDBPipelineBD'
        mmHeight = 3704
        mmLeft = 26194
        mmTop = 529
        mmWidth = 13758
        BandType = 4
        LayerName = Foreground
      end
      object pdbtxtNOMECLI: TppDBText
        DesignLayer = ppDesignLayer1
        UserName = 'pdbtxtNOMECLI'
        Border.mmPadding = 0
        DataField = 'NOMECLI'
        DataPipeline = ppDBPipelineBD
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = []
        ParentDataPipeline = False
        Transparent = True
        DataPipelineName = 'ppDBPipelineBD'
        mmHeight = 3704
        mmLeft = 44450
        mmTop = 529
        mmWidth = 36777
        BandType = 4
        LayerName = Foreground
      end
      object pdbtxtCPFCLI: TppDBText
        DesignLayer = ppDesignLayer1
        UserName = 'pdbtxtCPFCLI'
        Border.mmPadding = 0
        DataField = 'CPFCLI'
        DataPipeline = ppDBPipelineBD
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = []
        ParentDataPipeline = False
        Transparent = True
        DataPipelineName = 'ppDBPipelineBD'
        mmHeight = 3704
        mmLeft = 87048
        mmTop = 529
        mmWidth = 23813
        BandType = 4
        LayerName = Foreground
      end
      object pdbtxtDATAVENDA: TppDBText
        DesignLayer = ppDesignLayer1
        UserName = 'pdbtxtDATAVENDA'
        Border.mmPadding = 0
        DataField = 'DATAVENDA'
        DataPipeline = ppDBPipelineBD
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        DataPipelineName = 'ppDBPipelineBD'
        mmHeight = 3704
        mmLeft = 114036
        mmTop = 529
        mmWidth = 27517
        BandType = 4
        LayerName = Foreground
      end
      object pdbtxtDATAEMISSAO: TppDBText
        DesignLayer = ppDesignLayer1
        UserName = 'pdbtxtDATAEMISSAO'
        Border.mmPadding = 0
        DataField = 'DATAEMISSAO'
        DataPipeline = ppDBPipelineBD
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        DataPipelineName = 'ppDBPipelineBD'
        mmHeight = 3704
        mmLeft = 145786
        mmTop = 529
        mmWidth = 20373
        BandType = 4
        LayerName = Foreground
      end
      object pdbtxtDATAVENCIMENTO: TppDBText
        DesignLayer = ppDesignLayer1
        UserName = 'pdbtxtDATAVENCIMENTO'
        Border.mmPadding = 0
        DataField = 'DATAVENCIMENTO'
        DataPipeline = ppDBPipelineBD
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        DataPipelineName = 'ppDBPipelineBD'
        mmHeight = 3704
        mmLeft = 173567
        mmTop = 529
        mmWidth = 26723
        BandType = 4
        LayerName = Foreground
      end
      object pdbtxtTOTALVENDA: TppDBText
        DesignLayer = ppDesignLayer1
        UserName = 'pdbtxtTOTALVENDA'
        Border.mmPadding = 0
        DataField = 'TOTALVENDA'
        DataPipeline = ppDBPipelineBD
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        DataPipelineName = 'ppDBPipelineBD'
        mmHeight = 3704
        mmLeft = 230717
        mmTop = 529
        mmWidth = 21167
        BandType = 4
        LayerName = Foreground
      end
      object pdbtxtVALORRECEBIDO: TppDBText
        DesignLayer = ppDesignLayer1
        UserName = 'pdbtxtVALORRECEBIDO'
        Border.mmPadding = 0
        DataField = 'VALORRECEBIDO'
        DataPipeline = ppDBPipelineBD
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        DataPipelineName = 'ppDBPipelineBD'
        mmHeight = 3704
        mmLeft = 203730
        mmTop = 529
        mmWidth = 21431
        BandType = 4
        LayerName = Foreground
      end
      object pdbtxtSTATUS: TppDBText
        DesignLayer = ppDesignLayer1
        UserName = 'pdbtxtSTATUS'
        Border.mmPadding = 0
        DataField = 'STATUS'
        DataPipeline = ppDBPipelineBD
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        DataPipelineName = 'ppDBPipelineBD'
        mmHeight = 3704
        mmLeft = 259557
        mmTop = -529
        mmWidth = 21960
        BandType = 4
        LayerName = Foreground
      end
    end
    object ppFooterBand1: TppFooterBand
      Border.mmPadding = 0
      mmBottomOffset = 0
      mmHeight = 2646
      mmPrintPosition = 0
    end
    object ppDesignLayers1: TppDesignLayers
      object ppDesignLayer1: TppDesignLayer
        UserName = 'Foreground'
        LayerType = ltBanded
        Index = 0
      end
    end
    object ppParameterList1: TppParameterList
    end
  end
end
