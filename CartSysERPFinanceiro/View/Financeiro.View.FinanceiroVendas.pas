unit Financeiro.View.FinanceiroVendas;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FRelatorio, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf,
  FireDAC.Stan.Def, FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys,
  FireDAC.Phys.FB, FireDAC.Phys.FBDef, FireDAC.VCLUI.Wait, FireDAC.Stan.Param,
  FireDAC.DatS, FireDAC.DApt.Intf, FireDAC.DApt, ppParameter, ppDesignLayer,
  ppBands, ppCtrls, ppPrnabl, ppClass, ppCache, ppProd, ppReport, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, ppComm, ppRelatv, ppDB, ppDBPipe,
  Vcl.StdCtrls, Vcl.Buttons, Vcl.ComCtrls, Vcl.ExtCtrls;

type
  Tfrmrelatoriofinanceirovendas = class(Tfrmrelatorio)
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
    procedure execRelatorio;

  public
    { Public declarations }
  end;

var
  frmrelatoriofinanceirovendas: Tfrmrelatoriofinanceirovendas;

implementation

{$R *.dfm}

{ Tfrmrelatoriofinanceirovendas }


procedure Tfrmrelatoriofinanceirovendas.execRelatorio;
begin
  try
    FDCenexao.Connected:= True;

    fdqryGeneric.Active:= true;

    fdqryGeneric.Close;
    fdqryGeneric.Open;

    if fdqryGeneric.IsEmpty then
    begin
      MessageDlg('Nenhum venda encontrado.', mtError, [mbOK], 0);
      Exit;
    end
    else
    begin
      ppReportRelatorio.DeviceType := 'Screen';
      ppReportRelatorio.Print;
    end;

  except
  on E: Exception do
    raise Exception.CreateFmt('Erro: %s', [E.Message]);

  end;
end;

procedure Tfrmrelatoriofinanceirovendas.FormCreate(Sender: TObject);
begin
  inherited;
  execRelatorio;
end;

end.
