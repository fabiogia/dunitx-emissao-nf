unit NotaFiscal;

interface

uses SysUtils;

type
  TNotaFiscal = class
  private
    FNumero: Integer;
    FCliente: string;
    FValor: Currency;
    FEmitida: Boolean;
  public
    constructor Create(ANumero: Integer; ACliente: string; AValor: Currency);
    procedure Emitir;
    property Numero: Integer read FNumero;
    property Cliente: string read FCliente;
    property Valor: Currency read FValor;
    property Emitida: Boolean read FEmitida;
  end;

implementation

{ TNotaFiscal }

constructor TNotaFiscal.Create(ANumero: Integer; ACliente: string; AValor: Currency);
begin
  FNumero := ANumero;
  FCliente := ACliente;
  FValor := AValor;
  FEmitida := False;
end;

procedure TNotaFiscal.Emitir;
begin
  if (FCliente = '') then
    raise Exception.Create('Cliente não informado');
  if (FValor <= 0) then
    raise EArgumentException.Create('Valor inválido');

  FEmitida := True;
end;

end.

