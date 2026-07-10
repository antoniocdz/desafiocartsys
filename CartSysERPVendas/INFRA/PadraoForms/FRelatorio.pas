unit FRelatorio;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, ppComm, ppRelatv, ppDB, ppDBPipe,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Error, FireDAC.UI.Intf,
  FireDAC.Phys.Intf, FireDAC.Stan.Def, FireDAC.Stan.Pool, FireDAC.Stan.Async,
  FireDAC.Phys, FireDAC.Phys.FB, FireDAC.Phys.FBDef, FireDAC.VCLUI.Wait,
  FireDAC.Stan.Param, FireDAC.DatS, FireDAC.DApt.Intf, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, ppProd, ppClass, ppReport, ppBands,
  ppCache, ppDesignLayer, ppParameter, ppPrnabl, ppCtrls, Vcl.StdCtrls,
  Vcl.Buttons, Vcl.ComCtrls, Vcl.ExtCtrls;

type
  Tfrmrelatorio = class(TForm)
    ppDBPipelineBD: TppDBPipeline;
    FDCenexao: TFDConnection;
    dstConsulta: TDataSource;
    fdqryGeneric: TFDQuery;
    ppReportRelatorio: TppReport;
    ppParameterList1: TppParameterList;
    ppDesignLayers1: TppDesignLayers;
    ppDesignLayer1: TppDesignLayer;
    ppHeaderBand1: TppHeaderBand;
    ppDetailBand1: TppDetailBand;
    ppFooterBand1: TppFooterBand;
    plbl: TppLabel;
    pdbtxtCODIGOCLI: TppDBText;
    plbl1: TppLabel;
    pdbtxtNUMVENDA: TppDBText;
    plbl2: TppLabel;
    pdbtxtNOMECLI: TppDBText;
    plbl3: TppLabel;
    pdbtxtCPFCLI: TppDBText;
    ppLabel1: TppLabel;
    plbl4: TppLabel;
    pdbtxtDATAVENDA: TppDBText;
    plbl5: TppLabel;
    pdbtxtDATAEMISSAO: TppDBText;
    plbl6: TppLabel;
    pdbtxtDATAVENCIMENTO: TppDBText;
    plbl7: TppLabel;
    pdbtxtTOTALVENDA: TppDBText;
    plbl8: TppLabel;
    pdbtxtVALORRECEBIDO: TppDBText;
    plbl9: TppLabel;
    pdbtxtSTATUS: TppDBText;
    ppLine1: TppLine;
    Panel1: TPanel;
    lbdtemissaoi: TLabel;
    lbdtemissaof: TLabel;
    dtDataInicial: TDateTimePicker;
    dtDataFinal: TDateTimePicker;
    btnpesquisar: TBitBtn;
    btnSair: TBitBtn;
    procedure ppReportRelatorioPreviewFormCreate(Sender: TObject);
  private

  protected
    function ValidarData: Boolean;

  public
    { Public declarations }
  end;

var
  frmrelatorio: Tfrmrelatorio;

implementation

{$R *.dfm}

procedure Tfrmrelatorio.ppReportRelatorioPreviewFormCreate(Sender: TObject);
begin
  ppReportRelatorio.PreviewForm.WindowState := wsMaximized;
end;

function Tfrmrelatorio.ValidarData: Boolean;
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
