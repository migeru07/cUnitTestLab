namespace MyApp.Api.Tests;

public class PaymentServiceTests
{
    [Theory]
    [InlineData(100.00, 50.00, true)]  // Balance > Price
    [InlineData(50.00, 50.00, true)]   // Balance == Price
    [InlineData(30.00, 50.00, false)]  // Balance < Price
    public void ProcessPayment_ShouldReturnExpectedResult_DependingOnBalanceAndPrice(double balance, double price, bool expectedResult)
    {
        // Arrange
        var paymentService = new PaymentService();

        // Act
        bool result = paymentService.ProcessPayment((decimal)balance, (decimal)price);

        // Assert
        Assert.Equal(expectedResult, result);
    }
}
