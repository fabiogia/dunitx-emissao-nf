program EmissaoNF;

{$APPTYPE CONSOLE}

{$R *.res}

uses
  System.SysUtils,
  NotaFiscal in 'NotaFiscal.pas';

begin
  try
    { TODO -oUser -cConsole Main : Insert code here }
  except
    on E: Exception do
      Writeln(E.ClassName, ': ', E.Message);
  end;
end.
