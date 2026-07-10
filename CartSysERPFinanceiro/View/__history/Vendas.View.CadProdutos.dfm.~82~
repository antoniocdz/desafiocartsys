inherited frmcadProdutos: TfrmcadProdutos
  Caption = 'Cadastro de Produtos'
  StyleElements = [seFont, seClient, seBorder]
  TextHeight = 15
  inherited pnrodape: TPanel
    StyleElements = [seFont, seClient, seBorder]
    inherited bdnNavegar: TDBNavigator
      Hints.Strings = ()
      StyleElements = [seFont, seClient, seBorder]
    end
  end
  inherited pgcPrincipal: TPageControl
    ActivePage = tabManutencao
    inherited tabListagem: TTabSheet
      inherited pnCabecalho: TPanel
        StyleElements = [seFont, seClient, seBorder]
        inherited Label1: TLabel
          StyleElements = [seFont, seClient, seBorder]
        end
        inherited mskPesquisa: TMaskEdit
          StyleElements = [seFont, seClient, seBorder]
        end
        inherited btnPesquisar: TBitBtn
          OnClick = btnPesquisarClick
        end
      end
    end
    inherited tabManutencao: TTabSheet
      object Label2: TLabel
        Left = 3
        Top = 99
        Width = 75
        Height = 15
        Caption = 'Pre'#231'o Unit'#225'rio'
      end
      object rgStatus: TRadioGroup
        Tag = 2
        Left = 3
        Top = 152
        Width = 122
        Height = 65
        Caption = 'Status'
        Items.Strings = (
          'Ativo'
          'Inativo')
        TabOrder = 3
      end
      object edtdescricaoprod: TLabeledEdit
        Tag = 2
        Left = 5
        Top = 70
        Width = 444
        Height = 23
        EditLabel.Width = 51
        EditLabel.Height = 15
        EditLabel.Caption = 'Descri'#231#227'o'
        MaxLength = 100
        TabOrder = 1
        Text = ''
      end
      object edtCodigo: TLabeledEdit
        Tag = 1
        Left = 5
        Top = 25
        Width = 121
        Height = 23
        EditLabel.Width = 39
        EditLabel.Height = 15
        EditLabel.Caption = 'C'#243'digo'
        MaxLength = 10
        NumbersOnly = True
        TabOrder = 0
        Text = ''
      end
      object edtPrecoUnitario: TCurrencyEdit
        Tag = 2
        Left = 3
        Top = 115
        Width = 121
        Height = 23
        MaxLength = 10
        NumbersOnly = True
        TabOrder = 2
        Text = '0,00'
        FormatMask = '###,##0.00'
      end
    end
  end
  inherited dsPadrao: TDataSource
    Left = 696
    Top = 80
  end
  inherited cdsPesquisa: TClientDataSet
    Left = 628
    Top = 98
  end
  inherited cdsaux: TClientDataSet
    Left = 652
    Top = 26
  end
  inherited dsaux: TDataSource
    Left = 700
    Top = 26
  end
  inherited cdsProdutos: TClientDataSet
    Left = 570
    Top = 26
  end
  inherited dsProdutos: TDataSource
    Left = 594
    Top = 42
  end
  inherited cdsprevendas: TClientDataSet
    Left = 708
    Top = 146
  end
  inherited dsprevendas: TDataSource
    Left = 780
    Top = 82
  end
end
