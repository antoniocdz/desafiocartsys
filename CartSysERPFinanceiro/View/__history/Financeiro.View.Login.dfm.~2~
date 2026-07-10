object frmLogin: TfrmLogin
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  Caption = 'Login'
  ClientHeight = 345
  ClientWidth = 424
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  OnCreate = FormCreate
  TextHeight = 15
  object PFundo: TPanel
    Left = 0
    Top = 0
    Width = 424
    Height = 345
    Align = alClient
    AutoSize = True
    BevelOuter = bvLowered
    BevelWidth = 2
    TabOrder = 0
    object lbUsuario: TLabel
      Left = 24
      Top = 83
      Width = 40
      Height = 15
      Caption = 'Usuario'
    end
    object lbSenha: TLabel
      Left = 223
      Top = 83
      Width = 32
      Height = 15
      Caption = 'Senha'
    end
    object Label1: TLabel
      Left = 0
      Top = 175
      Width = 420
      Height = 15
      Caption = 
        '________________________________________________________________' +
        '____________________'
    end
    object btnAcessar: TButton
      Left = 96
      Top = 144
      Width = 75
      Height = 25
      Caption = '&Acessar'
      TabOrder = 0
      OnClick = btnAcessarClick
    end
    object edtLogin: TEdit
      Left = 24
      Top = 104
      Width = 177
      Height = 23
      TabOrder = 1
    end
    object edtSenha: TEdit
      Left = 223
      Top = 104
      Width = 177
      Height = 23
      PasswordChar = '*'
      TabOrder = 2
    end
    object btnSair: TButton
      Left = 214
      Top = 144
      Width = 75
      Height = 25
      Caption = '&Sair'
      TabOrder = 3
      OnClick = btnSairClick
    end
    object pGoogleAuth: TPanel
      Left = 2
      Top = 198
      Width = 420
      Height = 145
      Align = alBottom
      TabOrder = 4
      Visible = False
      object lblinfo: TLabel
        Left = 1
        Top = 1
        Width = 418
        Height = 33
        Align = alTop
        Alignment = taCenter
        Caption = 'Google Authenticator'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -27
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        ExplicitWidth = 250
      end
      object lblSuaKey: TLabel
        Left = 7
        Top = 52
        Width = 55
        Height = 16
        Caption = 'Sua Key :'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object lblCodigo: TLabel
        Left = 176
        Top = 52
        Width = 70
        Height = 16
        Caption = 'Seu C'#243'digo:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object lblToken: TLabel
        Left = 252
        Top = 44
        Width = 146
        Height = 33
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -27
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label2: TLabel
        Left = 7
        Top = 98
        Width = 94
        Height = 15
        Caption = 'Digte seu C'#243'digo:'
      end
      object edtSECRETKEYTOP: TEdit
        Left = 68
        Top = 52
        Width = 102
        Height = 23
        PasswordChar = '*'
        ReadOnly = True
        TabOrder = 0
      end
      object edtSeuCodigo: TEdit
        Left = 107
        Top = 96
        Width = 134
        Height = 23
        NumbersOnly = True
        TabOrder = 1
      end
      object btnValidar: TButton
        Left = 252
        Top = 96
        Width = 91
        Height = 25
        Caption = 'Enviar'
        TabOrder = 2
        OnClick = btnValidarClick
      end
    end
  end
  object dsPadrao: TDataSource
    DataSet = cdsPesquisar
    Left = 220
    Top = 8
  end
  object cdsPesquisar: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 236
    Top = 10
  end
  object FDCenexao: TFDConnection
    Params.Strings = (
      'Database=C:\CartSys\Data\CARTSYSERPVENDAS.FDB'
      'User_Name=SYSDBA'
      'Password=adm123'
      'DriverID=FB')
    LoginPrompt = False
    Left = 32
    Top = 16
  end
  object fdmemNumTentativas: TFDMemTable
    FieldDefs = <>
    IndexDefs = <>
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    StoreDefs = True
    Left = 336
    Top = 16
    object fdmemNumTentativasNumTentativas: TIntegerField
      FieldName = 'NumTentativas'
    end
  end
  object dtsNumTentativas: TDataSource
    DataSet = fdmemNumTentativas
    Left = 351
    Top = 24
  end
  object tmAtualizaToken: TTimer
    Enabled = False
    OnTimer = tmAtualizaTokenTimer
    Left = 40
    Top = 184
  end
end
