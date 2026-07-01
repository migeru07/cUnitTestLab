namespace CalculadoraApp.Tests;

public class CalculadoraTests
{
    [Fact]
    public void Sumar_DebeRetornarResultado()
        => Assert.Equal(5, new Calculadora().Sumar(2, 3));

    [Fact]
    public void Dividir_DebeRetornarResultado()
        => Assert.Equal(2, new Calculadora().Dividir(4, 2));

    [Fact]
    public void Dividir_Cero_DebeLanzarExcepcion()
        => Assert.Throws<Exception>(() => new Calculadora().Dividir(4, 0));
}
