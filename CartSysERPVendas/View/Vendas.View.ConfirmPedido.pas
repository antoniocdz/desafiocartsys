unit Vendas.View.ConfirmPedido;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FRelatorio, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf,
  FireDAC.Stan.Def, FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys,
  FireDAC.Phys.FB, FireDAC.Phys.FBDef, FireDAC.VCLUI.Wait, FireDAC.Stan.Param,
  FireDAC.DatS, FireDAC.DApt.Intf, FireDAC.DApt, ppParameter, ppDesignLayer,
  ppBands, ppCtrls, ppPrnabl, ppClass, ppCache, ppProd, ppReport, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, ppDB, ppComm, ppRelatv, ppDBPipe,
  Vcl.StdCtrls, Vcl.Buttons, Vcl.ComCtrls, Vcl.ExtCtrls;

type
  Tfrmrelatoriopedido = class(Tfrmrelatorio)
    procedure btnpesquisarClick(Sender: TObject);
  private

  public
    { Public declarations }
  end;

var
  frmrelatoriopedido: Tfrmrelatoriopedido;

implementation

{$R *.dfm}

procedure Tfrmrelatoriopedido.btnpesquisarClick(Sender: TObject);
begin
  inherited;
  try
    if ValidarData
    then
    begin
      FDCenexao.Connected:= True;

      fdqryGeneric.Close;
      fdqryGeneric.SQL.Clear;
      fdqryGeneric.SQL.Add(
      'SELECT ' +
      '    V.NUMVENDA, ' +
      '    V.DATAVENDA, ' +
      '    V.TOTALVENDA, ' +
      '    C.CODIGOCLI, ' +
      '    C.NOMECLI, ' +
      '    C.CPFCLI, ' +
      '    CR.DATAEMISSAO, ' +
      '    CR.DATAVENCIMENTO, ' +
      '    CR.VALORRECEBIDO, ' +
      '    CR.STATUS ' +
      'FROM VENDAS V ' +
      'INNER JOIN CLIENTES C ON C.CODIGOCLI = V.CODIGOCLI ' +
      'INNER JOIN FIN_CONTAS_RECEBER CR ON CR.NUMVENDA = V.NUMVENDA ' +
      'WHERE CR.STATUS = ''Quitado'' ' +
      'AND CR.DATAEMISSAO BETWEEN :DATAINICIAL AND :DATAFINAL ' +
      'ORDER BY CR.DATAEMISSAO');

      fdqryGeneric.ParamByName('DATAINICIAL').AsDate :=
          dtDataInicial.Date;

      fdqryGeneric.ParamByName('DATAFINAL').AsDate :=
          dtDataFinal.Date;

      fdqryGeneric.Open;

      if fdqryGeneric.IsEmpty then
      begin
        MessageDlg('Nenhum pedido encontrado.', mtError, [mbOK], 0);
        Exit;
      end
      else
      begin
        ppReportRelatorio.DeviceType := 'Screen';
        ppReportRelatorio.Print;
     end;
    end
    else
      MessageDlg('Data Emissão inválida.', mtError, [mbOK], 0);
  except
    on E: Exception do
      raise Exception.CreateFmt('Erro: %s', [E.Message]);

  end;
end;

end.
