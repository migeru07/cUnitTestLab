namespace MyApp.Api;

public class PaymentService
{
    public bool ProcessPayment(decimal balance, decimal price)
    {
        if (balance >= price)
        {
            return true;
        }
        else
        {
            return false;
        }
    }
}
