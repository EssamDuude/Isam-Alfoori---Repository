import java.util.Scanner;

public class JavaPattern {

    static int n = 5;

    static Scanner sc = new Scanner(System.in);

     static void showMenu() {
        System.out.println();
        System.out.println("====== JAVA PATTERN PAPERS ======");
        System.out.println("1. Hollow Square");
        System.out.println("2. Repeated Number Triangle");
        System.out.println("3. Reverse Number");
        System.out.println("4. Full Diamond");
        System.out.println("5. Hollow Diamond");
        System.out.println("6. X Pattern");
        System.out.println("7. Hourglass");
        System.out.println("8. Descending Alphabet Triangle");
        System.out.println("9. Odd Number Triangle");
        System.out.println("10. Plus Sign");
        System.out.println("11. Exit.");

    }

    static void HollowSquare() {
    
        for (int i=0; i<n; i++) {
            for (int j=0; j<n; j++) {
                
                if (i == 0 || i==n - 1 || j==0 || j==n - 1) {
                    System.out.print("* ");
                } else {
                    System.out.print("  ");
                }
            }
            System.out.println();

        }
    }

       static void RepeatedNumTriangle() {

        for (int i=1; i<=n;i++) {
            for (int j=1;j<=i;j++) {
                System.out.print(i + " ");
            }
            System.out.println();
        }
    }
        
       static void ReverseNumTriangle() {


        for (int i = n; i >= 1; i--) {
            for (int j = 1; j <= i; j++) {
                System.out.print(i + " ");
            }
            System.out.println();
        }
    }
        

       static void FullDiamond() {

          for ( int i = 1; i <= n; i++ ) {
            //Space
            for (int k = n+1; k >= i; k--) {
                System.out.print(" ");
            }
            //Stars
            for (int j = 1; j<=(2 * i -1); j++) {
                System.out.print("*");
            }
             System.out.println();
        }

        for ( int i = n-1; i >= 1; i-- ) {
            //Space
            for (int k = n+1; k >= i; k--) {
                System.out.print(" ");
            }
            //Stars
            for (int j = 1; j<=(2 * i -1); j++) {
                System.out.print("*");
            }
             System.out.println(); 
        }
        

    }

       static void HollowDiamond() {

       for (int i = 1; i <= n; i++) {
            // leading spaces
            for (int j = 1; j <= n - i; j++) {
                System.out.print(" ");
            }
            // first star
            System.out.print("*");
            if (i > 1) {
                for (int j = 1; j <= 2 * i - 3; j++) {
                    System.out.print(" ");
                }
                System.out.print("*");
            }
            System.out.println();
        }

        for (int i= n-1; i>=1; i--) {
            for (int j=1; j<= n-i; j++) {
                System.out.print(" ");
            }
            System.out.print("*");
            
            if (i > 1) {
                for (int j = 1; j <= 2 * i - 3; j++) {
                    System.out.print(" ");
                }
                System.out.print("*");
            }
            System.out.println();
        }
    }


       static void XPattern() {

        for (int i= 0; i<n; i++) {
            for (int j=0; j<n; j++) {
        
                if (i==j || i+j ==n - 1) {
                    System.out.print("*");
                } else {
                    System.out.print(" ");
                }
            }
            System.out.println();
        }
        

    }
        static void HourGlass() {

        for (int i = 0; i < n; i++) {

            for (int j = 0; j < n; j++) {
                // top row, bottom row, or either diagonal
                if (i==0 || i== n-1 || i==j || i+j == n-1) {
                    System.out.print("*");
                } else {
                    System.out.print(" ");
                }
            }
            System.out.println();
        }
    

    }
       static void DescendingAplhabetTriangle() {

        for (int i = 1; i <= n; i++) {
            for (int j = 0; j < i; j++) {
    
                System.out.print((char) ('A' + n - 1 - j));
            }
            System.out.println();
        }
    }
       static void OddNumberTriangle() {

        int odd = 1;
        for (int i = 1; i <= n; i++) {
            for (int j = 1; j <= i; j++) {
                System.out.print(odd + " ");
                odd += 2;
            }
            System.out.println();
        }
    }

       static void PlusSign() {

        int mid = n / 2;

        for (int i = 0; i < n; i++) {
            for (int j = 0; j < n; j++) {
                if (i == mid || j == mid) {
                    System.out.print("* ");
                } else {
                    System.out.print("  ");
                }
            }
            System.out.println();
        }
    }
        


    public static void main(String[] args) {
        int number = -1;

    do {
        showMenu();
        System.out.print("Choose an option: ");

        try {
            number = Integer.parseInt(sc.nextLine());

            switch (number) {
                case 1:
                    HollowSquare();
                    break;
                case 2:
                    RepeatedNumTriangle();
                    break;
                case 3:
                    ReverseNumTriangle();;
                    break;
                case 4:
                    FullDiamond();
                    break;
                case 5:
                    HollowDiamond();
                    break;
                case 6:
                   XPattern();
                    break;
                case 7:
                    HourGlass();
                    break;
                case 8:
                    DescendingAplhabetTriangle();
                    break;
                case 9:
                    OddNumberTriangle();
                    break;
                case 10:
                    PlusSign();
                    break;
                case 11:
                    System.out.println("Thank you for your time!");
                    break;
                default:
                    System.out.println("Invalid option. Choose from the menu.");
                    break;
            }
        } catch (NumberFormatException e) {
            System.out.println("Invalid input. Please enter a number from the menu.");
            number = -1;
        }
    } while (number != 11);

    sc.close();


    


        
    }

    
    
}
