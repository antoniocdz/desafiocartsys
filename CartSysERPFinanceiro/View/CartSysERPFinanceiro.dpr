program CartSysERPFinanceiro;

uses
  FastMM4,
  Vcl.Forms,
  System.UITypes,
  FCadastro in '..\INFRA\PadraoForms\FCadastro.pas' {frmcadpadrao},
  Dao.ConexaoFactory.Interfaces in '..\Dao\Dao.ConexaoFactory.Interfaces.pas',
  FEnum in '..\INFRA\PadraoForms\FEnum.pas',
  Enter in '..\INFRA\Components\Terceiros\Teclas\Enter.pas',
  Financeiro.View.Principal in 'Financeiro.View.Principal.pas' {frmPrincipal},
  Financeiro.View.Login in 'Financeiro.View.Login.pas' {frmLogin},
  Base32U in '..\INFRA\Components\Terceiros\Google Authenticator\Base32U.pas',
  GoogleOTP in '..\INFRA\Components\Terceiros\Google Authenticator\GoogleOTP.pas',
  FConsulta in '..\INFRA\PadraoForms\FConsulta.pas' {frmconsultapadrao},
  Financeiro.View.Consulta.InfoFinanceira in 'Financeiro.View.Consulta.InfoFinanceira.pas' {frmconsultainfofinanceira},
  FRelatorio in '..\INFRA\PadraoForms\FRelatorio.pas' {frmrelatorio},
  Financeiro.View.FinanceiroVendas in 'Financeiro.View.FinanceiroVendas.pas' {frmrelatoriofinanceirovendas},
  FGrafico in '..\INFRA\PadraoForms\FGrafico.pas' {frmgrafico},
  Financeiro.View.Grafico.OVF in 'Financeiro.View.Grafico.OVF.pas' {frmgraficoovf},
  Financeiro.View.Grafico.OVP in 'Financeiro.View.Grafico.OVP.pas' {frmgraficoovp};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.Title := 'ERP Financeiro';
  ReportMemoryLeaksOnShutdown := True;

  Application.CreateForm(TfrmLogin, frmLogin);
  Application.CreateForm(Tfrmgraficoovp, frmgraficoovp);
  if FrmLogin.ShowModal = mrOk then
  begin
    frmLogin.Free;
    frmLogin := nil;

    Application.CreateForm(TfrmPrincipal, frmPrincipal);
//    Application.CreateForm(TfrmPrincipal, frmPrincipal);

    Application.Run;
  end
  else
  begin
    frmLogin.Free;
    frmLogin := nil;
  end;

end.
