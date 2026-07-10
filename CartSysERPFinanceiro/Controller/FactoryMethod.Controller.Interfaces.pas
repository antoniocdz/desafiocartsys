unit FactoryMethod.Controller.Interfaces;

interface
uses
  Model.Concrete.Cliente, Model.Concrete.Produto;

{Produtos}
type
  iController = interface
    ['{EAF3BA79-257A-4566-B1C2-5E7AFE2AA051}']
    function Entidades : iModelEntidadeFactory;
  end;
type
  TController = class(TInterfacedObject, iController)
    private
      FModelEntidades : iModelEntidadeFactory;
    public
      constructor Create;
      destructor Destroy; override;
      class function New : iController;
      function Entidades : iModelEntidadeFactory;
  end;

{Clientes}
type
  iControllerCliente = interface
    ['{C3F817B6-8435-4D73-9B0B-DBF4CACA48FA}']
    function EntidadesCliente : iModelEntidadeClienteFactory;
end;

type
  TControllerCliente = class(TInterfacedObject, iControllerCliente)
    private
      FModelEntidadesCliente : iModelEntidadeClienteFactory;
    public
      constructor Create;
      destructor Destroy; override;
      class function New : iControllerCliente;
      function EntidadesCliente : iModelEntidadeClienteFactory;
  end;

implementation


{ TController Produtos }
constructor TController.Create;
begin
  FModelEntidades := TModelEntidadesFactory.New;
end;
destructor TController.Destroy;
begin
  inherited;
end;
function TController.Entidades: iModelEntidadeFactory;
begin
  Result := FModelEntidades;
end;
class function TController.New: iController;
begin
  Result := Self.Create;
end;
{ TControllerCliente }

constructor TControllerCliente.Create;
begin
    FModelEntidadesCliente := TModelEntidadesClienteFactory.New;
end;

destructor TControllerCliente.Destroy;
begin

  inherited;
end;

function TControllerCliente.EntidadesCliente: iModelEntidadeClienteFactory;
begin
    Result := FModelEntidadesCliente;
end;

class function TControllerCliente.New: iControllerCliente;
begin
  Result := Self.Create;
end;


end.
