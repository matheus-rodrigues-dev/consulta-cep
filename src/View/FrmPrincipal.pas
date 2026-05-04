unit FrmPrincipal;

interface

uses
  Winapi.Windows,
  Winapi.Messages,
  System.SysUtils,
  System.Classes,
  System.Threading,
  System.Character,
  Vcl.Controls,
  Vcl.Forms,
  Vcl.Graphics,
  Vcl.StdCtrls,
  Vcl.ExtCtrls,
  CEP.Model.Endereco,
  CEP.Model.Consulta;

type
  TFrmPrincipal = class(TForm)
    pnlTopo: TPanel;
    lblTitulo: TLabel;
    lblCEP: TLabel;
    edtCEP: TEdit;
    btnConsultar: TButton;
    lblStatus: TLabel;
    grpEndereco: TGroupBox;
    lblLogradouro: TLabel;
    lblComplemento: TLabel;
    lblBairro: TLabel;
    lblCidade: TLabel;
    lblUF: TLabel;
    lblIBGE: TLabel;
    lblDDD: TLabel;
    edtLogradouro: TEdit;
    edtComplemento: TEdit;
    edtBairro: TEdit;
    edtCidade: TEdit;
    edtUF: TEdit;
    edtIBGE: TEdit;
    edtDDD: TEdit;
    lblProvedor: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure btnConsultarClick(Sender: TObject);
    procedure edtCEPKeyPress(Sender: TObject; var Key: Char);
    procedure edtCEPChange(Sender: TObject);
  private
    FConsulta: TConsultaCEP;
    procedure LimparCampos;
    procedure PreencherCampos(const aEndereco: TEnderecoInfo);
    procedure SetBusy(const aBusy: Boolean);
    procedure SetStatus(const aMsg: string; const aErro: Boolean = False;
      const aSucesso: Boolean = False);
    function CEPSomenteDigitos: string;
  end;

var
  FormPrincipal: TFrmPrincipal;

implementation

{$R *.dfm}

uses
  CEP.Provider.Factory;

procedure TFrmPrincipal.FormCreate(Sender: TObject);
begin
  FConsulta := TConsultaCEP.Create;
  TCEPProviderFactory.RegistrarProviders(FConsulta);
  LimparCampos;
end;

procedure TFrmPrincipal.FormDestroy(Sender: TObject);
begin
  FConsulta.Free;
end;

function TFrmPrincipal.CEPSomenteDigitos: string;
var
  C: Char;
begin
  Result := EmptyStr;

  for C in edtCEP.Text do
  begin
    if C.IsDigit then
      Result := Result + C;
  end;
end;

procedure TFrmPrincipal.edtCEPKeyPress(Sender: TObject; var Key: Char);
begin
  // Aceita apenas dígitos, hífen (para digitação manual), Backspace e Enter
  if not (Key.IsDigit or (Key = '-') or (Key = #8) or (Key = #13)) then
    Key := #0;
end;

procedure TFrmPrincipal.edtCEPChange(Sender: TObject);
begin
  btnConsultar.Enabled := Length(CEPSomenteDigitos) = 8;

  if btnConsultar.Enabled then
    SetStatus(EmptyStr)
  else
    SetStatus(EmptyStr);
end;

procedure TFrmPrincipal.LimparCampos;
begin
  edtLogradouro.Clear;
  edtComplemento.Clear;
  edtBairro.Clear;
  edtCidade.Clear;
  edtUF.Clear;
  edtIBGE.Clear;
  edtDDD.Clear;

  lblProvedor.Caption := EmptyStr;
end;

procedure TFrmPrincipal.PreencherCampos(const aEndereco: TEnderecoInfo);
begin
  edtLogradouro.Text  := aEndereco.Logradouro;
  edtComplemento.Text := aEndereco.Complemento;
  edtBairro.Text      := aEndereco.Bairro;
  edtCidade.Text      := aEndereco.Cidade;
  edtUF.Text          := aEndereco.UF;
  edtIBGE.Text        := aEndereco.IBGE;
  edtDDD.Text         := aEndereco.DDD;

  lblProvedor.Caption := 'Fonte: ' + aEndereco.Provedor;
end;

procedure TFrmPrincipal.SetBusy(const aBusy: Boolean);
begin
  btnConsultar.Enabled := not aBusy;
  edtCEP.Enabled       := not aBusy;

  if aBusy then
    Screen.Cursor := crHourGlass
  else
    Screen.Cursor := crDefault;
end;

procedure TFrmPrincipal.SetStatus(const aMsg: string; const aErro: Boolean;
  const aSucesso: Boolean);
begin
  lblStatus.Caption := aMsg;

  if aErro then
    lblStatus.Font.Color := clRed
  else if aSucesso then
    lblStatus.Font.Color := clGreen
  else
    lblStatus.Font.Color := clGrayText;
end;

procedure TFrmPrincipal.btnConsultarClick(Sender: TObject);
var
  CEP: string;
begin
  CEP := CEPSomenteDigitos;
  LimparCampos;

  SetBusy(True);
  SetStatus('Consultando...');

  TTask.Run(
    procedure
    var
      Endereco: TEnderecoInfo;
      Encontrado: Boolean;
      ErroMsg: string;
    begin
      Encontrado := False;
      ErroMsg    := EmptyStr;
      try
        Encontrado := FConsulta.Executar(CEP, Endereco);
      except
        on E: Exception do
          ErroMsg := E.Message;
      end;

      TThread.Synchronize(nil,
        procedure
        begin
          SetBusy(False);

          if ErroMsg <> EmptyStr then
          begin
            SetStatus(ErroMsg, True);
          end
          else if Encontrado then
          begin
            PreencherCampos(Endereco);
            SetStatus('CEP encontrado.', False, True);
          end
          else
          begin
            SetStatus('CEP não encontrado em nenhum provedor.', True);
          end;
        end);
    end);
end;

end.
