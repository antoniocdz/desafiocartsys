unit Vendas.View.Login;

interface

uses
  Winapi.Windows,
  Winapi.Messages,
  System.SysUtils,
  System.Variants,
  System.Classes,
  Vcl.Graphics,
  Vcl.Controls,
  Vcl.Forms,
  Vcl.Dialogs,
  Vcl.ExtCtrls,
  GoogleOTP,
  Vcl.StdCtrls,
  System.Hash,
  FactoryMethod.Controller.Interfaces,
  Vendas.View.Principal,
  Data.DB, Datasnap.DBClient, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys, FireDAC.VCLUI.Wait,
  FireDAC.Comp.Client, FireDAC.Phys.FB, FireDAC.Phys.FBDef, FireDAC.Stan.Param,
  FireDAC.DatS, FireDAC.DApt.Intf, FireDAC.Comp.DataSet;

type
  TfrmLogin = class(TForm)
    PFundo: TPanel;
    btnAcessar: TButton;
    edtLogin: TEdit;
    edtSenha: TEdit;
    btnSair: TButton;
    lbUsuario: TLabel;
    lbSenha: TLabel;
    dsPadrao: TDataSource;
    cdsPesquisar: TClientDataSet;
    FDCenexao: TFDConnection;
    fdmemNumTentativas: TFDMemTable;
    dtsNumTentativas: TDataSource;
    fdmemNumTentativasNumTentativas: TIntegerField;
    Label1: TLabel;
    pGoogleAuth: TPanel;
    lblinfo: TLabel;
    edtSECRETKEYTOP: TEdit;
    lblSuaKey: TLabel;
    lblCodigo: TLabel;
    lblToken: TLabel;
    Label2: TLabel;
    edtSeuCodigo: TEdit;
    btnValidar: TButton;
    tmAtualizaToken: TTimer;
    procedure btnAcessarClick(Sender: TObject);
    procedure btnSairClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btnValidarClick(Sender: TObject);
    procedure tmAtualizaTokenTimer(Sender: TObject);
  private
    Fkey: String;
    Fcodigo: Integer;
    FSecretKeyTop: String;

    _AcessoBloqueado: String;

    function MFASecret(pUser, pPassWord: String): string;
    function PassWordSecret(pSenha: String): String;
    function VerificarSenha(pUser, pPassWord: String): Boolean;
    procedure TentativasDeAcesso(pUser: string; pNumTentativas: Integer; pBloqueio: string);

    function SetOTP_SECRET_KEY(pKey : String): String;
    function GeraToken(pOTPSECRET : String) : String;
  public
    property pkey: String read FKey;
    property pcodigo: integer read FCodigo;
  end;

var
  frmLogin: TfrmLogin;

implementation

{$R *.dfm}

procedure TfrmLogin.btnAcessarClick(Sender: TObject);
var
  sSenhaSecret: string;
  sOK: string;
begin
  _AcessoBloqueado:= 'N';
  sSenhaSecret := PassWordSecret(edtSenha.Text);

  if VerificarSenha(edtLogin.Text, sSenhaSecret) then
  begin
    pGoogleAuth.Visible:= True;

    edtSECRETKEYTOP.Text:= MFASecret(edtLogin.Text, sSenhaSecret);


    tmAtualizaToken.Enabled := True;
    tmAtualizaToken.Interval:= 6000;

    edtLogin.Enabled:= False;
    edtSenha.Enabled:= False;
    btnAcessar.Enabled:= False;

    edtSeuCodigo.SetFocus;
  end
  else
  begin
    if _AcessoBloqueado = 'N'
     then
       MessageDlg('Usuário ou senha inválidos.', mtError, [mbOK], 0);
  end;

end;

procedure TfrmLogin.btnSairClick(Sender: TObject);
begin
   ModalResult := mrCancel;
end;

procedure TfrmLogin.btnValidarClick(Sender: TObject);
begin
  if IntToStr(Fcodigo) = Trim(edtSeuCodigo.Text)
  then
    ModalResult := mrOk
  else
    MessageDlg('Código inválido.', mtError, [mbOK], 0);
end;

procedure TfrmLogin.FormCreate(Sender: TObject);
begin
  pGoogleAuth.Visible:= False;
end;

function TfrmLogin.GeraToken(pOTPSECRET: String): String;
var
  sToken : Integer;
begin
  sToken := CalculateOTP(Fkey);
  Fcodigo := sToken;

  /// Formatação padrão Google
  Result := copy(Format('%.6d',[sToken]),1,3) + ' ' + copy(Format('%.6d',[sToken]),4,6)  ;

end;

function TfrmLogin.MFASecret(pUser, pPassWord: String): string;
var
  sQuery: TFDQuery;
begin
  try
    FDCenexao.Connected:= True;

    sQuery := TFDQuery.Create(nil);

    sQuery.Connection := FDCenexao;
    sQuery.Close;
    sQuery.SQL.Text :=
      'select * From Usuarios ' +
      'where login = :login ' +
      'and senha_hash = :senha_hash';

    sQuery.ParamByName('login').AsString      := pUser;
    sQuery.ParamByName('senha_hash').AsString := pPassWord;
    sQuery.Open;

    Result:= sQuery.FieldByName('MFA_SECRET').AsString;
  finally
     FreeAndNil(sQuery);
  end;

end;

function TfrmLogin.PassWordSecret(pSenha: String): String;
begin
  Result:= THashSHA2.GetHashString(Trim(pSenha), THashSHA2.TSHA2Version.SHA256);
end;

function TfrmLogin.SetOTP_SECRET_KEY(pKey: String): String;
begin
  Fkey := pKey;
end;

procedure TfrmLogin.TentativasDeAcesso(pUser: string; pNumTentativas: Integer; pBloqueio: string);
var
  sQuery: TFDQuery;
begin
  try
    FDCenexao.Connected:= True;

    sQuery := TFDQuery.Create(nil);

    sQuery.Connection := FDCenexao;

    sQuery.Close;
    sQuery.SQL.Text :=
      'UPDATE USUARIOS ' +
      'SET TENTATIVAS = :TENTATIVAS, ' +
      '    BLOQUEADO =  :BLOQUEADO ' +
      'WHERE LOGIN = :LOGIN ';

    sQuery.ParamByName('TENTATIVAS').AsInteger := pNumTentativas;
    sQuery.ParamByName('BLOQUEADO').AsString := pBloqueio;
    sQuery.ParamByName('LOGIN').AsString := pUser;

    sQuery.ExecSQL;
  finally
     FreeAndNil(sQuery);
  end;



end;

procedure TfrmLogin.tmAtualizaTokenTimer(Sender: TObject);
begin
  if pGoogleAuth.Visible = True
  then
    lblToken.Caption := GeraToken(Fkey);
end;

function TfrmLogin.VerificarSenha(pUser, pPassWord: String): Boolean;
var
  sQuery: TFDQuery;
  snumtentativas: Integer;
begin
  try
    FDCenexao.Connected:= True;

    sQuery := TFDQuery.Create(nil);

    sQuery.Connection := FDCenexao;

    sQuery.Close;
    sQuery.SQL.Text := 'select * from usuarios where login = :login';
    sQuery.ParamByName('login').AsString := pUser;
    sQuery.Open;


    fdmemNumTentativas.Open;

    if fdmemNumTentativasNumTentativas.AsInteger = 0
    then
    begin
      fdmemNumTentativas.Append;
      fdmemNumTentativasNumTentativas.AsInteger:= 1;
      fdmemNumTentativas.Post;
    end
    else
    begin
      fdmemNumTentativas.Edit;
      fdmemNumTentativasNumTentativas.AsInteger:= fdmemNumTentativasNumTentativas.AsInteger + 1;
      fdmemNumTentativas.Post;
    end;

    snumtentativas:= fdmemNumTentativasNumTentativas.AsInteger;
    if snumtentativas >=3 then
    begin
      if not sQuery.IsEmpty
       then
       begin
         TentativasDeAcesso(pUser, snumtentativas, 'S');
         _AcessoBloqueado:= 'S';
       end;

      fdmemNumTentativas.Close;
    end;

    if not sQuery.IsEmpty
     then
     begin
        if sQuery.FieldByName('Tentativas').AsInteger < 3
        then
        begin
          FreeAndNil(sQuery);

          TentativasDeAcesso(pUser, snumtentativas, 'N');

          sQuery := TFDQuery.Create(nil);
          sQuery.Connection := FDCenexao;
          sQuery.Close;
          sQuery.SQL.Text :=
            'select * From Usuarios ' +
            'where login = :login ' +
            'and senha_hash = :senha_hash';

          sQuery.ParamByName('login').AsString := pUser;
          sQuery.ParamByName('senha_hash').AsString := pPassWord;
          sQuery.Open;

          if not sQuery.IsEmpty
           then
            begin
              FreeAndNil(sQuery);
              TentativasDeAcesso(pUser, 0, 'N');
              Result:= True
            end
          else
          begin
            FreeAndNil(sQuery);
            TentativasDeAcesso(pUser, snumtentativas, 'N');
            Result:= False;
          end;
        end
        else
        begin
          FreeAndNil(sQuery);
          TentativasDeAcesso(pUser, 3, 'S');
          _AcessoBloqueado:= 'S';
          MessageDlg('O número de Tentativas foram 3! Entre em conato com Adminstrador.', mtError, [mbOK], 0);
        end;

     end
     else
     begin
       FreeAndNil(sQuery);
       Result:= False;
     end;

  except
    on E: Exception do
    begin
      FreeAndNil(sQuery);
      Result:= False;
      raise Exception.CreateFmt('Erro: %s', [E.Message]);
    end;

  end;

end;

end.
