namespace MyApp.Api.Tests;

public class CalculatorTests
{

    [Fact]
    public void Sum_SumOfTwoNumber_MustReturn5()
    {
        // Arrange 
        int expected = 5; 
        var calculator = new Calculator();
        
        // Act
        var result = calculator.Sum(1, 3);

        // Assert
        Assert.Equal(expected, result);
    }
}
