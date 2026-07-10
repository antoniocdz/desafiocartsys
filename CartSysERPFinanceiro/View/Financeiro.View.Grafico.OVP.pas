unit Financeiro.View.Grafico.OVP;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FGrafico, Data.DB, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf,
  FireDAC.Stan.Def, FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys,
  FireDAC.Phys.FB, FireDAC.Phys.FBDef, FireDAC.VCLUI.Wait, FireDAC.Stan.Param,
  FireDAC.DatS, FireDAC.DApt.Intf, FireDAC.DApt, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, VCLTee.TeEngine, Vcl.ExtCtrls, VCLTee.TeeProcs,
  VCLTee.Chart, VCLTee.DBChart, VCLTee.Series;

type
  Tfrmgraficoovp = class(Tfrmgrafico)
  private
    procedure exibirgrafico;
  public
    { Public declarations }
  end;

var
  frmgraficoovp: Tfrmgraficoovp;

implementation

{$R *.dfm}

{ Tfrmgraficoovp }

procedure Tfrmgraficoovp.exibirgrafico;
begin
  fdConexao.Connected:= True;

  fdqryGeneric.Close;
  fdqryGeneric.SQL.Clear;
  fdqryGeneric.SQL.Add(
    'SELECT                                               ' +
    '    CAST(V.DATAVENDA AS DATE) DATA,                  ' +
    '    COUNT(DISTINCT V.NUMVENDA) TOTAL                 ' +
    'FROM VENDAS V                                        ' +
    'INNER JOIN VENDASITENS VI                            ' +
    'ON VI.NUMVENDA = V.NUMVENDA                          ' +
    'WHERE VI.STATUSVENDAS = ''Pendente''                 ' +
    'GROUP BY CAST(V.DATAVENDA AS DATE)                   ' +
    'ORDER BY DATA                                        '
  );

  fdqryGeneric.Open;

  dbchatovf.Title.Text.Clear;
  dbchatovf.Title.Text.Add('Ordens de Vendas Pendentes');

  Series1.Clear;
  Series1.ColorEachPoint := True;

  while not fdqryGeneric.Eof do
  begin
    Series1.Add(
      fdqryGeneric.FieldByName('TOTAL').AsInteger,
      DateToStr(fdqryGeneric.FieldByName('DATA').AsDateTime)
    );

    fdqryGeneric.Next;
  end;
end;

end.
