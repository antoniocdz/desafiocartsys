unit Vendas.View.Principal;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Menus, Vcl.Imaging.pngimage,
  Vcl.ExtCtrls, Vcl.StdCtrls, Vcl.Buttons, RLReport, Enter;

type
  TfrmPrincipal = class(TForm)
    mMenu: TMainMenu;
    Cadastros: TMenuItem;
    Movimentao: TMenuItem;
    Sair1: TMenuItem;
    Vendas1: TMenuItem;
    frmClientes: TMenuItem;
    frmProdutos: TMenuItem;
    imglogo: TImage;
    Relatorio1: TMenuItem;
    confirmaodepedido1: TMenuItem;
    procedure Sair1Click(Sender: TObject);
    procedure frmClientesClick(Sender: TObject);
    procedure frmProdutosClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure Vendas1Click(Sender: TObject);
    procedure confirmaodepedido1Click(Sender: TObject);
  private
    TeclaEnter: TMREnter;
    procedure AbreForm(aClasseForm: TComponentClass; var aForm);

  public

  end;

var
  frmPrincipal: TfrmPrincipal;

implementation
uses
  Vendas.View.CadClientes,
  Vendas.View.CadProdutos,
  Vendas.View.ConfirmPedido,
  Vendas.View.PreVendas;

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

procedure TfrmPrincipal.confirmaodepedido1Click(Sender: TObject);
begin
  AbreForm(Tfrmrelatoriopedido, frmrelatoriopedido);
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

procedure TfrmPrincipal.frmClientesClick(Sender: TObject);
begin
  AbreForm(TfrmcadClientes, frmcadClientes);
end;

procedure TfrmPrincipal.frmProdutosClick(Sender: TObject);
begin
    AbreForm(TfrmcadProdutos, frmcadProdutos);
end;

procedure TfrmPrincipal.Sair1Click(Sender: TObject);
begin
  Application.Terminate;
end;

procedure TfrmPrincipal.Vendas1Click(Sender: TObject);
begin
  AbreForm(TFrmPreVendas,FrmPreVendas);
end;

end.
