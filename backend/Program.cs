using System;

class Program
{
    static void Main()
    {
        int temperatura = 28;

        if (temperatura > 30)
        {
            Console.WriteLine("Hace calor");
        }
        else if (temperatura >= 20)
        {
            Console.WriteLine("Temperatura agradable");
        }
        else
        {
            Console.WriteLine("Hace frío");
        }
    }
}
