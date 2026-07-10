unit Financeiro.View.Principal;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Menus, Vcl.Imaging.pngimage,
  Vcl.ExtCtrls, Vcl.StdCtrls, Vcl.Buttons, RLReport, Enter, VCLTee.TeEngine,
  VCLTee.TeeProcs, VCLTee.Chart, Data.DB, VCLTee.DBChart,
  FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.UI.Intf,
  FireDAC.Stan.Def, FireDAC.Stan.Pool, FireDAC.Phys, FireDAC.Phys.FB,
  FireDAC.Phys.FBDef, FireDAC.VCLUI.Wait, FireDAC.Comp.Client,
  FireDAC.Comp.DataSet, VCLTee.Series;

type
  TfrmPrincipal = class(TForm)
    mMenu: TMainMenu;
    Sair1: TMenuItem;
    Relatorio1: TMenuItem;
    DBChartInfoVendas: TDBChart;
    Consulta1: TMenuItem;
    IinformaesFinanceiras1: TMenuItem;
    dstConsulta: TDataSource;
    fdqryGeneric: TFDQuery;
    fdConexao: TFDConnection;
    bargraficoSeries: TBarSeries;
    Grficos1: TMenuItem;
    FinanceirodasVendas1: TMenuItem;
    Ordensdevendasfinalizadas1: TMenuItem;
    Ordensdevendaspendentes1: TMenuItem;
    procedure Sair1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure IinformaesFinanceiras1Click(Sender: TObject);
    procedure FinanceirodasVendas1Click(Sender: TObject);
    procedure Ordensdevendasfinalizadas1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure Ordensdevendaspendentes1Click(Sender: TObject);
  private
    TeclaEnter: TMREnter;
    procedure AbreForm(aClasseForm: TComponentClass; var aForm);
    procedure AbreRpt(aClasseForm: TComponentClass; var aForm);

  public

  end;

var
  frmPrincipal: TfrmPrincipal;

implementation
uses
  Financeiro.View.Consulta.InfoFinanceira,
  Financeiro.View.FinanceiroVendas,
  Financeiro.View.Grafico.OVF,
  Financeiro.View.Grafico.OVP;

{$R *.dfm}

procedure TfrmPrincipal.AbreForm(aClasseForm: TComponentClass; var aForm);
begin
  try
    Application.CreateForm(aClasseForm,aForm);
    Tform(aForm).ShowModal;
  finally
    FreeAndNil(Tform(aForm));
  end;
end;

procedure TfrmPrincipal.AbreRpt(aClasseForm: TComponentClass; var aForm);
begin
  try
    Application.CreateForm(aClasseForm,aForm);
    Tform(aForm).Show;
  finally
    FreeAndNil(Tform(aForm));
  end;
end;

procedure TfrmPrincipal.FinanceirodasVendas1Click(Sender: TObject);
begin
  AbreRpt(Tfrmrelatoriofinanceirovendas, frmrelatoriofinanceirovendas);
end;

procedure TfrmPrincipal.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if TeclaEnter <> nil
   then FreeAndNil(TeclaEnter);
end;

procedure TfrmPrincipal.FormCreate(Sender: TObject);
begin
  TeclaEnter:= TMREnter.Create(Self);
  TeclaEnter.FocusEnabled:= True;
  TeclaEnter.FocusColor:= clInfoBk;

end;

procedure TfrmPrincipal.FormShow(Sender: TObject);
begin
  bargraficoSeries.ColorEachPoint := True;
end;

procedure TfrmPrincipal.IinformaesFinanceiras1Click(Sender: TObject);
begin
  AbreForm(Tfrmconsultainfofinanceira, frmconsultainfofinanceira);
end;

procedure TfrmPrincipal.Ordensdevendasfinalizadas1Click(Sender: TObject);
begin
  AbreForm(Tfrmgraficoovf, frmgraficoovf);
end;

procedure TfrmPrincipal.Ordensdevendaspendentes1Click(Sender: TObject);
begin
   AbreForm(Tfrmgraficoovp, frmgraficoovp);
end;

procedure TfrmPrincipal.Sair1Click(Sender: TObject);
begin
  Application.Terminate;
end;

end.
