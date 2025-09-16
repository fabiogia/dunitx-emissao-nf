unit TestNotaFiscal;

interface

uses
  DUnitX.TestFramework, System.SysUtils,
  NotaFiscal;

type
  [TestFixture]
  TTestNotaFiscal = class
  private
    fNotaFiscal: TNotaFiscal;
  public
    [Setup]
    procedure Setup;
    [TearDown]
    procedure TearDown;
    // Sample Methods
    // Simple single Test
    [Test]
    procedure TestCriacao;

    // Test with TestCase Attribute to supply parameters.
    [Test]
    [TestCase('TestValor',  '1.2')]
    [TestCase('TestValor', '3.4')]
    procedure TestValor(valorEsperado: Currency);

    [Test]
    procedure TestEmitirComSucesso;
    [Test]
    procedure TestEmitirComValorInvalido;
    [Test]
    procedure TestEmitirSemCliente;
  end;

implementation

procedure TTestNotaFiscal.Setup;
begin
   fNotaFiscal := TNotaFiscal.Create(1, 'Cliente Teste 1', 987.1);
end;

procedure TTestNotaFiscal.TearDown;
begin
   fNotaFiscal.Free;
end;

procedure TTestNotaFiscal.TestCriacao;
begin
   Assert.AreEqual(1, fNotaFiscal.Numero, 'Número incorreto');
   Assert.AreEqual('Cliente Teste 1', fNotaFiscal.Cliente, 'Cliente incorreto');
//   Assert.AreEqual<Currency>(100.50, fNotaFiscal.Valor, 'Valor incorreto');
   Assert.IsFalse(fNotaFiscal.Emitida, 'Nota não deveria estar emitida');
end;

procedure TTestNotaFiscal.TestValor(valorEsperado: Currency);
begin
   Assert.AreEqual<Currency>(valorEsperado, fNotaFiscal.Valor, 'Valor incorreto');
end;

procedure TTestNotaFiscal.TestEmitirComSucesso;
begin
   fNotaFiscal.Emitir;
   Assert.IsTrue(fNotaFiscal.Emitida, 'Nota deveria estar emitida');
end;

procedure TTestNotaFiscal.TestEmitirSemCliente;
begin
   fNotaFiscal.Free;
   fNotaFiscal := TNotaFiscal.Create(2, '', 200.00);

   Assert.WillRaise(
      procedure
      begin
         fNotaFiscal.Emitir;
      end,
      EArgumentException,
      'Deveria lançar exceção por cliente vazio'
   );
end;

procedure TTestNotaFiscal.TestEmitirComValorInvalido;
begin
   fNotaFiscal.Free;
   fNotaFiscal := TNotaFiscal.Create(3, 'Cliente Y', 0);

   Assert.WillRaise(
      procedure
      begin
         fNotaFiscal.Emitir;
      end,
      Exception,
      'Deveria lançar exceção por valor inválido'
   );
end;

initialization
  TDUnitX.RegisterTestFixture(TTestNotaFiscal);

end.
