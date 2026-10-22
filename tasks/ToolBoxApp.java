import java.util.Scanner;

public class ToolBoxApp {

    public static void main(String[] args){

        Scanner scanner = new Scanner(System.in);
        int number;

        do{
           menu();
           System.out.print("Select an option : ");
            number = scanner.nextInt();
            switch (number) {
                case 1:
                    CelsiusToFahrenheit();
                    break;
                case 2:
                    evenOrOdd();
                    break;
                case 3:
                    maxOfThree();
                    break;
                case 4:
                    factorial();
                    break;
                 case 5:
                    multiplicationTable();
                    break;
                 case 6:
                    starTriangle();
                    break;
                 case 7:
                    isPrimeOrNot();
                    break;
                 case 8:
                    reverseNumber();
                    break;
                 case 9:
                    numberPyramid();
                    break;
                 case 0:
                    exit();
                    break;
            }
        } while (number != 0);
    }

    static void menu() {
        System.out.println("1. celcius to fahrenheit");
        System.out.println("2. even or odd");
        System.out.println("3. max of three");
        System.out.println("4. factorial");
        System.out.println("5. multiplication table");
        System.out.println("6. star triangle");
        System.out.println("7. is prime or not?");
        System.out.println("8. reverse number");
        System.out.println("9. number pyramid");
        System.out.println("0. exit");
    }


    static void CelsiusToFahrenheit() {
        Scanner input1 = new Scanner(System.in);
    System.out.print("Enter the temperature in Celsius:");
    String temp = input1.nextLine();
    
    double convert = Double.parseDouble(temp);
    double f = convert * 9/5 + 32;

    System.out.println("The temperature in Fahrenheit is: " + f);

    }
     public static void evenOrOdd() {
        Scanner input1 = new Scanner(System.in);
       System.out.println("Choose a number: ");
       int number = input1.nextInt();

        if (number % 2 == 0) {
            System.out.println(number + " is even.");
        } else {
            System.out.println(number + " is odd.");
        }
    }

    public static void maxOfThree() {
        Scanner input1 = new Scanner(System.in);
        System.out.println("Enter the first integer: ");
        System.out.println("Enter the second integer: ");
        System.out.println("Enter the third integer: ");

        int number1 = input1.nextInt();
        int number2 = input1.nextInt();
        int number3 = input1.nextInt();


        int bigger = number1;
        if (number2 > number1) {
            bigger = number2;
        }

        if (number3 > number2) {
            bigger = number3;
        }

        System.out.println("The largest number is " + bigger);

    }

    public static void factorial() {
        Scanner input1 = new Scanner(System.in);
        System.out.print("Enter a number between 0 and 15: ");
        int number = input1.nextInt();

        if (number < 0 || number > 15) {
            System.out.println("Number must be between 0 and 15.");
            return;
        }
        long result = 1;

        for (int i = 1; i <= number; i++) {
            result = result * i;
        }

        System.out.println(number + "! = " + result);
    }

    static void multiplicationTable() {
        Scanner input1 = new Scanner(System.in);
        System.out.print("Enter a number: ");
        int number = input1.nextInt();

        System.out.println("Multiplication Table of " + number + ":");
        for (int i = 1; i <= 10; i++) {
            int result = number * i;
            System.out.println(number + " x " + i + " = " + result);
        }
    }

    static void starTriangle() {
        Scanner input1 = new Scanner(System.in);
        System.out.print("Enter the number of rows: ");
        int rows = input1.nextInt();

        for (int i = 1; i <= rows; i++) {
            for (int j = 1; j <= i; j++) {
                System.out.print("* ");
            }
            System.out.println();
        }
    }

    static void isPrimeOrNot() {
        Scanner input1 = new Scanner(System.in);
        System.out.print("Enter a number: ");
        int number = input1.nextInt();

        if (number <= 1) {
            System.out.println(number + " is not a prime number.");
            return;
        }

        boolean isPrime = true;
        for (int i = 2; i <= Math.sqrt(number); i++) {
            if (number % i == 0) {
                isPrime = false;
                break;
            }
        }

        if (isPrime) {
            System.out.println(number + " is a prime number.");
        } else {
            System.out.println(number + " is not a prime number.");
        }
    }

    static void reverseNumber() {
        Scanner input1 = new Scanner(System.in);
        System.out.print("Enter a number: ");
        int number = input1.nextInt();

        int reversed = 0;
        while (number != 0) {
            int digit = number % 10;
            reversed = reversed * 10 + digit;
            number /= 10;
        }

        System.out.println("Reversed number: " + reversed);
    }

    static void numberPyramid() {
        Scanner input1 = new Scanner(System.in);
        System.out.print("Enter the number of rows: ");
        int rows = input1.nextInt();

        for (int i = 1; i <= rows; i++) {
            for (int j = 1; j <= rows - i; j++) {
                System.out.print(" ");
            }
            for (int k = 1; k <= (2 * i - 1); k++) {
                System.out.print(i);
            }
            System.out.println();
        }
    }

    static void exit() {
        System.out.println("Exiting the program. Goodbye!");
    }








}