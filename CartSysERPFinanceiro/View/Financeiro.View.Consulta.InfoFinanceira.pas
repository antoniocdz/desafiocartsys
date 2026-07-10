unit Financeiro.View.Consulta.InfoFinanceira;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FConsulta,
  FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.UI.Intf,
  FireDAC.Stan.Def, FireDAC.Stan.Pool, FireDAC.Phys, FireDAC.Phys.FB,
  FireDAC.Phys.FBDef, FireDAC.VCLUI.Wait, Data.DB, FireDAC.Comp.Client,
  FireDAC.Comp.DataSet, Vcl.StdCtrls,
  Vcl.Buttons, Vcl.ComCtrls, Vcl.ExtCtrls, Vcl.Grids, Vcl.DBGrids;

type
  Tfrmconsultainfofinanceira = class(Tfrmconsultapadrao)
    btnSair: TBitBtn;
    procedure btnpesquisarClick(Sender: TObject);

  private

  public

  end;

var
  frmconsultainfofinanceira: Tfrmconsultainfofinanceira;

implementation

{$R *.dfm}

procedure Tfrmconsultainfofinanceira.btnpesquisarClick(Sender: TObject);
begin
  inherited;

  try
    if ValidarData
    then
    begin
      fdConexaoConsulta.Connected:= True;

      fdQryGeneric.Close;
      fdQryGeneric.SQL.Clear;

      fdQryGeneric.SQL.Add('SELECT');
      fdQryGeneric.SQL.Add('      CR.NUMVENDA,');
      fdQryGeneric.SQL.Add('      C.NOMECLI,');
      fdQryGeneric.SQL.Add('      CR.DATAEMISSAO,');
      fdQryGeneric.SQL.Add('      CR.DATAVENCIMENTO,');
      fdQryGeneric.SQL.Add('      CR.VALORORIGINAL,');
      fdQryGeneric.SQL.Add('      CR.VALORRECEBIDO,');
      fdQryGeneric.SQL.Add('      CR.SALDO,');
      fdQryGeneric.SQL.Add('      CR.STATUS');
      fdQryGeneric.SQL.Add('FROM FIN_CONTAS_RECEBER CR');
      fdQryGeneric.SQL.Add('INNER JOIN CLIENTES C');
      fdQryGeneric.SQL.Add('ON C.CODIGOCLI = CR.CODIGOCLI');
      fdQryGeneric.SQL.Add('WHERE CR.DATAEMISSAO BETWEEN :DATAINI AND :DATAFIM');
      fdQryGeneric.SQL.Add('ORDER BY CR.DATAEMISSAO');

      fdQryGeneric.ParamByName('DATAINI').AsDate := dtDataInicial.Date;
      fdQryGeneric.ParamByName('DATAFIM').AsDate := dtDataFinal.Date;

      fdQryGeneric.Open;

      if fdqryGeneric.IsEmpty then
      begin
        MessageDlg('Nenhuma informação financeira encontrado.', mtError, [mbOK], 0);
        Exit;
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
