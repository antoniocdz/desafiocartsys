program CartSysERPVendas;

uses
  FastMM4,
  Vcl.Forms,
  System.UITypes,
  FCadastro in '..\INFRA\PadraoForms\FCadastro.pas' {frmcadpadrao},
  Dao.ConexaoFactory.Interfaces in '..\Dao\Dao.ConexaoFactory.Interfaces.pas',
  FactoryMethod.Controller.Interfaces in '..\Controller\FactoryMethod.Controller.Interfaces.pas',
  Model.Concrete.Produto in '..\Model\Model.Concrete.Produto.pas',
  Model.Concrete.Cliente in '..\Model\Model.Concrete.Cliente.pas',
  FEnum in '..\INFRA\PadraoForms\FEnum.pas',
  Enter in '..\INFRA\Components\Terceiros\Teclas\Enter.pas',
  Model.Concrete.PreVenda in '..\Model\Model.Concrete.PreVenda.pas',
  Dao.DmDadosVisuais in '..\Dao\Dao.DmDadosVisuais.pas' {DmDadosVisuais: TDataModule},
  Vendas.View.CadClientes in 'Vendas.View.CadClientes.pas' {frmcadClientes},
  Vendas.View.CadProdutos in 'Vendas.View.CadProdutos.pas' {frmcadProdutos},
  Vendas.View.PreVendas in 'Vendas.View.PreVendas.pas' {FrmPreVendas},
  Vendas.View.Principal in 'Vendas.View.Principal.pas' {frmPrincipal},
  Vendas.View.Login in 'Vendas.View.Login.pas' {frmLogin},
  FRelatorio in '..\INFRA\PadraoForms\FRelatorio.pas' {frmrelatorio},
  Vendas.View.ConfirmPedido in 'Vendas.View.ConfirmPedido.pas' {frmrelatoriopedido};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.Title := 'ERP Vendas';
  ReportMemoryLeaksOnShutdown := True;

  Application.CreateForm(TfrmLogin, frmLogin);
  if FrmLogin.ShowModal = mrOk then
  begin
    frmLogin.Free;
    frmLogin := nil;

    Application.CreateForm(TfrmPrincipal, frmPrincipal);
    Application.CreateForm(TfrmcadClientes, frmcadClientes);
    Application.CreateForm(TfrmcadProdutos, frmcadProdutos);
    Application.CreateForm(TFrmPreVendas, FrmPreVendas);
    Application.CreateForm(TfrmPrincipal, frmPrincipal);

    Application.Run;
  end
  else
  begin
    frmLogin.Free;
    frmLogin := nil;
  end;

end.
