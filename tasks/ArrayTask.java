import java.util.Scanner;

public class ArrayTask {

   static Scanner sc = new Scanner(System.in);
public static void main(String[] args) {
    // Question 1
    int[] q1 = {12, 7, 25, 3, 18, 9, 30, 14};
    printSumAndAverage(q1);
    // Question 2
    int[] q2 = {12, 7, 25, 3, 18, 9, 30, 14};
    printMaxAndMin(q2);
    // Question 3
    int[] q3 = {12, 7, 25, 3, 18, 9, 30, 14};
    printCountAndIndex(q3, 18);
    // Question 4
    int[] q4 = {12, 7, 25, 3, 18, 9, 30, 14};
    int[] reversedArray = reverseArray(q4);

    // Question 5
    StoreGrades();
    sc.close();
}

// Questoin 1 
public static int sumArray(int[] arr){
    int sum = 0;
    for (int i = 0; i < arr.length; i++) {
        sum += arr[i];
    }
    return sum;
}
public static double averageArray(int[] arr){
    int sum = sumArray(arr);
    return (double) sum / arr.length;
}

 public static void printSumAndAverage(int[] arr) {
        System.out.println("Sum: " + sumArray(arr));
        System.out.println("Average: " + averageArray(arr) + "\n");
    }

// Question 2
public static int findMax(int[] arr){
    int max = arr[0];
    for (int i = 1; i < arr.length; i++) {
        if (arr[i] > max) {
            max = arr[i];
        }
    }
    return max;
}
 public static int findMin(int[] arr){
    int min = arr[0];
    for (int i = 1; i < arr.length; i++) {
        if (arr[i] < min) {
            min = arr[i];
        }
    }
    return min;
}

public static void printMaxAndMin(int[] arr) {
        System.out.println("Max: " + findMax(arr));
        System.out.println("Min: " + findMin(arr) + "\n");
    }
// Question 3
public static int countEven(int[] arr) {
    
    int count = 0;
    for (int i = 0; i < arr.length; i++) {
        if (arr[i] % 2 == 0) {
            count++;
        }
    }
    return count;
}

public static int indexOf(int[] arr, int target)   {
    for (int i = 0; i < arr.length; i++) {
        if (arr[i] == target) {
            return i;
        }
    }
    System.out.println("The target " + target + " is not found in the array.");
    return -1; // Return -1 if the target is not found
}

public static void printCountAndIndex(int[] arr, int target) {
        System.out.println("Count of even numbers: " + countEven(arr));
        int index = indexOf(arr, target);
        if (index != -1) {
            System.out.println("Index of " + target + ": " + index);
        }
    }

// Question 4
public static int[] reverseArray(int[] arr){
    int[] reversed = new int[arr.length];
    for (int i = 0; i < arr.length; i++) {
        reversed[i] = arr[arr.length - 1 - i];
    }
    return reversed;
}

public static void printArray(int[] arr) {
    System.out.print("[");
    for (int i = 0; i < arr.length; i++) {
        System.out.print(arr[i]);
        if (i < arr.length - 1) {
            System.out.print(", ");
        }
    }
    System.out.println("]");
}

public static int[] readGrades(int size){
    Scanner input = new Scanner(System.in);
    int[] grades = new int[size];
    for (int i = 0; i < size; i++) {
        System.out.print("Enter grade " + (i + 1) + ": ");
        grades[i] = input.nextInt();
    }
    return grades;
}
public static void countPassed(int[] grades){
    int pass = 0;
    int fail = 0;
    for (int i = 0; i < grades.length; i++) {
        if (grades[i] >= 50) {
            pass++;
        } else {
            fail++;
        }
    }
     System.out.println("***************");
    System.out.println("Passed: " + pass);
        System.out.println("Failed: " + fail+"\n");
}

public static void StoreGrades() {
    int[] grades = new int[5];
    for (int i = 0; i < grades.length; i++) {
        System.out.print("Enter grade " + (i + 1) + ": ");
        int grade = sc.nextInt();
        grades[i] = grade;
    }
    countPassed(grades);
}
}
// End of Code