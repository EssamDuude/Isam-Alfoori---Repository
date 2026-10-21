public class PyramidStars {

    public static void  main(String[] args) {
        for ( int i = 1; i <= 7; i++ ) {
            //Space
            for (int k = 6; k >= i; k--) {
                System.out.print(" ");
            }
            //Stars
            for (int j = 1; j<=(2 * i -1); j++) {
                System.out.print("*");
            }
             System.out.println(); 
        }

        for ( int i = 6; i >= 1; i-- ) {
            //Space
            for (int k = 6; k >= i; k--) {
                System.out.print(" ");
            }
            //Stars
            for (int j = 1; j<=(2 * i -1); j++) {
                System.out.print("*");
            }
             System.out.println(); 
        }
    }
}

