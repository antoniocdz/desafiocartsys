unit FConsulta;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.StdCtrls,
  Vcl.Buttons,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, FireDAC.UI.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Phys, FireDAC.VCLUI.Wait, FireDAC.Phys.FB,
  FireDAC.Phys.FBDef, Vcl.Grids, Vcl.DBGrids;

type
  Tfrmconsultapadrao = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    lbdtemissaoi: TLabel;
    dtDataInicial: TDateTimePicker;
    dtDataFinal: TDateTimePicker;
    lbdtemissaof: TLabel;
    btnpesquisar: TBitBtn;
    dstConsulta: TDataSource;
    fdqryGeneric: TFDQuery;
    fdConexaoConsulta: TFDConnection;
    DBGridConsulta: TDBGrid;
  private

  protected
    function ValidarData: Boolean;

  public

  end;

var
  frmconsultapadrao: Tfrmconsultapadrao;

implementation

{$R *.dfm}

{ Tfrmconsultapadrao }

function Tfrmconsultapadrao.ValidarData: Boolean;
begin
  if (dtDataInicial.Date < StrToDate('01/01/1900'))
    or
    (dtDataFinal.Date < StrToDate('01/01/1900'))
    or
    (dtDataInicial.Date > dtDataFinal.Date)
  then
    Result:= False
  else
    Result:= True;
end;

end.
