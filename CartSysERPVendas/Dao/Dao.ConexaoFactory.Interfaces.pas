unit Dao.ConexaoFactory.Interfaces;

interface

uses
  FireDAC.Comp.Client;

type
  IConexaoFactory = interface
    ['{3334583F-A549-439F-89F6-2CBF8245DB81}']
    function GetConexao: TFDConnection;
  end;

  TConexaoFactory = class abstract(TInterfacedObject, IConexaoFactory)
  public
    function GetConexao: TFDConnection; virtual; abstract;
  end;

  TFirebirdConexaoFactory = class(TConexaoFactory)
  public
    function GetConexao: TFDConnection; override;
  end;

implementation
uses
  System.SysUtils;

{TFirebird}
function TFirebirdConexaoFactory.GetConexao: TFDConnection;
var
  conn : TFDConnection;
begin
  Result := TFDConnection.Create(nil);

  try
    Result.LoginPrompt := False;

    with Result.Params do
    begin
      Clear;

      DriverID := 'FB';

      Database := 'C:\CartSys\Data\CARTSYSERPVENDAS.FDB';

      UserName := 'SYSDBA';
      Password := 'adm123';

      Add('CharacterSet=UTF8');
    end;

    Result.Connected := True;

  except
    on E: Exception do
      raise Exception.CreateFmt('Erro: %s', [E.Message]);
  end;

end;

end.
