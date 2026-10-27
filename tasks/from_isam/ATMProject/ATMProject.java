import java.util.Scanner;

public class ATMProject {

    static int pin = 1234;
    static int attempts = 3;
    static double balance = 1000;
    static double depositCount;
    static double depositTotal;
    static double withdrawCount;
    static double withdrawTotal;

    public static Scanner sc = new Scanner(System.in);

    static void Menu() {
        System.out.println("Welcome to the ATM");
        System.out.println("1. Check Balance");
        System.out.println("2. Deposit");
        System.out.println("3. Withdraw");
        System.out.println("4. Account Tier");
        System.out.println("5. SavingProjects");
        System.out.println("6. Receipt Summary");
        System.out.println("7. Change PIN");
        System.out.println("0. Exit");
    }

    static void checkBalance() {
        System.out.println("Your current balance is: $" + balance);
    }

    static void deposit() {

        System.out.print("Enter the amount to deposit: ");
        double amount = sc.nextDouble();

        if (amount <= 0 || amount > 5000) {
            System.out.println("Deposit amount must be greater than zero and less than or equal to 5000.");
            return;
        }

        balance += amount;
        depositCount++;
        depositTotal += amount;
        System.out.println("Successfully deposited: " + amount + " OMR");
    }

    static void withdraw() {
        System.out.print("Enter the amount to withdraw: ");
        double amount = sc.nextDouble();

        if (amount <= 0 || amount % 10 != 0) {
            System.out.println("Withdrawal amount must be greater than zero and a multiple of 10.");
            return;
        } else if (amount > 1000) {
            System.out.println("Withdrawal amount cannot exceed 1000.");
            return;
        } else if (amount > balance) {
            System.out.println("Insufficient funds. Your current balance is: $" + balance);
            return;
        } else {
            if (amount <= 500) {
                balance -= amount;
                withdrawCount++;
                withdrawTotal += amount;
                System.out.println("Successfully withdrew: " + amount + " OMR");
            }
        }
    }

    static void savingProjects() {
        double interestRate = 0;
        if (balance >= 10000) {
            interestRate = 0.05;
        } else if (balance >= 5000) {
            interestRate = 0.02;
        } else {
            interestRate = 0.01;
        }
        double yearbalance = balance * interestRate;
        for (int i = 1; i < 5; i++) {
            balance += yearbalance;
        }
    }

    static void receiptSummary() {

        System.out.println("Receipt Summary:");
        System.out.println("Total Deposits: " + depositCount + " transactions, Total Amount: $" + depositTotal);
        System.out.println("Total Withdrawals: " + withdrawCount + " transactions, Total Amount: $" + withdrawTotal);
    }

    static void accountTier() {

        if (balance >= 10000) {
            System.out.println("Your account tier is: Gold ");
            System.out.print("Rate : 5% ");
        } else if (balance >= 5000) {
            System.out.println("Your account tier is: Silver");
            System.out.print("Rate : 2% ");
        } else {
            System.out.println("Your account tier is: Bronze");
            System.out.print("Rate : 1% ");
        }
    }

    static void changePin() {
        System.out.print("Enter your current PIN: ");
        int currentPin = sc.nextInt();

        if (currentPin != pin) {
            System.out.println("Incorrect current PIN.");

        }

        System.out.print("Enter your new PIN: ");
        int newPin = sc.nextInt();

        if (newPin < 1000 || newPin > 9999) {
            System.out.println("PIN must be a 4-digit number.");
            return;
        }

        if (newPin >= 1000 && newPin <= 9999) {
            System.out.println("Are you sure you want to change the PIN? (y/n) ");
            String confirm = sc.nextLine();

            if (confirm.equalsIgnoreCase("y")) {
                pin = newPin;
                System.out.println("PIN changed successfully.");
            } else {
                System.out.println("PIN change canceled.");
            }
        }
    }

    public static void main(String[] args) {

        boolean authenticated = false;
        for (int i = 0; i < attempts; i++) {
            System.out.print("Enter your PIN: ");
            int enteredPin = sc.nextInt();
            if (enteredPin == pin) {
                authenticated = true;
                System.out.println("Welcome!");
                break;
            } else {
                System.out.println("Incorrect PIN. Attempts left: " + (attempts - i - 1));
            }
        }

        if (!authenticated) {
            System.out.println("Card locked.");
            return;
        }

        int number;

        do {
            Menu();
            System.out.print("Select an option : ");
            number = sc.nextInt();
            switch (number) {
                case 1:
                    checkBalance();
                    break;
                case 2:
                    deposit();
                    break;
                case 3:
                    withdraw();
                    break;
                case 4:
                    accountTier();
                    break;
                case 5:
                    savingProjects();
                    break;
                case 6:
                    receiptSummary();
                    break;
                case 7:
                    changePin();
                    break;
                case 8:
                    changePin();
                    break;
                case 0:
                    System.out.println("Thank you for using the ATM. Goodbye!");
                    break;
            }
        } while (number != 0);
        sc.close();
    }
}
