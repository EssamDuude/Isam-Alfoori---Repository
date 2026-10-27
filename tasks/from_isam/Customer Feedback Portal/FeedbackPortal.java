import java.io.*;
import java.util.Scanner;

public class FeedbackPortal {

    static int counter = 0;
    static String[] names = new String[100];
    static int[] ratings = new int[100];
    static String[] comments = new String[100];

    static Scanner sc = new Scanner(System.in);

    static void showMenu() {
        System.out.println();
        System.out.println("====== CUSTOMER FEEDBACK PORTAL ======");
        System.out.println("1. Add feedback");
        System.out.println("2. Show all feedback");
        System.out.println("3. Show average rating");
        System.out.println("4. Search by rating");
        System.out.println("5. Delete feedback");
        System.out.println("6. Save to file");
        System.out.println("7. Save and Exit");
    }

    static void addFeedback() {
        if (counter >= 100) {
            System.out.println("The list is full. Delete some feedback first.");
            showMenu();
        }

        System.out.print("Whats your name? : ");
        String name = sc.nextLine().trim();
        if (name.isEmpty()) {
            System.out.println("Name cannot be empty.");
            return;
        }

        int rating = 0;
        while (true) {
            System.out.print("Rating (1-5) : ");
            try {
                rating = Integer.parseInt(sc.nextLine().trim());
                if (rating >= 1 && rating <= 5) {
                    break;
                } else {
                    System.out.println("Rating must be between 1 and 5.");
                }
            } catch (Exception e) {
                System.out.println("Please enter a number between 1 and 5.");
            }
        }

        System.out.print("What are your thoughts about it? : ");
        String comment = sc.nextLine();
        if (comment.isEmpty()) {
            System.out.println("Comment cannot be empty.");
            return;
        }

        name = name.replace("|", "/");
        comment = comment.replace("|", "/");

        names[counter] = name;
        ratings[counter] = rating;
        comments[counter] = comment;
        counter++;

        System.out.println("Feedback added. Thank you, " +name+ "");
        

    }

    static void showAll() {
        if (counter==0) {
            System.out.println("No feedback yet");
            return;
        }
        for (int i=0;i<counter;i++) {
            System.out.println((i + 1) + ". " + names[i] + " | Rating: " + ratings[i] + " | " + comments[i]);
        }
    }

    static void showAverage() {
        if (counter==0) {
            System.out.println("No feedback yet.");
            return;
        }
        int total = 0;
        for (int i=0;i<counter;i++) {
            total += ratings[i];
        }
        double average= (double) total/counter;
        System.out.printf("Average rating: %.2f (from %d feedback)%n", average, counter);
    }

    static void searchByRating() {
        System.out.print("Enter rating to search (1-5) : ");
        int wanted;
        try {
            wanted = Integer.parseInt(sc.nextLine().trim());
        } catch (Exception e) {
            System.out.println("Error: please enter a number.");
            return;
        }

        if (wanted<1 || wanted>5) {
            System.out.println("Rating must be between 1 and 5.");
        }

        boolean found = false;
        for (int i=0;i<counter;i++) {
            if (ratings[i] == wanted) {
                System.out.println((i + 1) + ". " + names[i] + " | Rating: " + ratings[i] + " | " + comments[i]);
                found = true;
            }
        }
        if (!found) {
            System.out.println("No feedback with rating " + wanted + ".");
        }
    }

    static void deleteFeedback() {
        if (counter == 0) {
            System.out.println("No feedback to delete.");
            return;
        }

        showAll();
        System.out.print("Enter the number of the feedback to delete : ");
        int number;
        try {
            number = Integer.parseInt(sc.nextLine().trim());
        } catch (Exception e) {
            System.out.println("Error: please enter a number.");
            return;
        }

        if (number < 1 || number > counter) {
            System.out.println("Invalid number.");
            return;
        }

        int index = number - 1;
        for (int i=index; i<counter-1; i++) {
            names[i] = names[i + 1];
            ratings[i] = ratings[i + 1];
            comments[i] = comments[i + 1];
        }
        counter--;
        names[counter] = null;
        ratings[counter] = 0;
        comments[counter] = null;

        System.out.println("Feedback deleted.");
    }

    static void saveFeedback() {

        File file = new File("feedback.txt");
        try (BufferedWriter writer = new BufferedWriter(new FileWriter(file))) {
            for (int i = 0; i < counter; i++) {
                writer.write(names[i] + "|" + ratings[i] + "|" + comments[i]);
                writer.newLine();
            }
            System.out.println("Saved " + counter + " feedback to " + file);

            writer.close();
        } catch (IOException e) {
            System.out.println("Error: " + e.getMessage());
        }
    }

    static void loadFeedback() {
    File file = new File("feedback.txt");
    if (!file.exists()) {
        return;
    }
    try (BufferedReader reader = new BufferedReader(new FileReader(file))) {
        String line;
        while ((line = reader.readLine()) != null && counter < 100) {
            String[] parts = line.split("\\|", 3);
            if (parts.length < 3) {
                continue;
            }
            try {
                names[counter] = parts[0];
                ratings[counter] = Integer.parseInt(parts[1]);
                comments[counter] = parts[2];
                counter++;
            } catch (NumberFormatException e) {
                System.out.println("Skipped a bad line in file: " + line);
            }
        }
        System.out.println("Loaded " + counter + " feedback from "+file);
    } catch (IOException e) {
        System.out.println("Error: " + e.getMessage());
    }
}

    public static void main(String[] args) {
    loadFeedback();
    int number = -1;

    do {
        showMenu();
        System.out.print("Choose an option: ");

        try {
            number = Integer.parseInt(sc.nextLine());

            switch (number) {
                case 1:
                    addFeedback();
                    break;
                case 2:
                    showAll();
                    break;
                case 3:
                    showAverage();
                    break;
                case 4:
                    searchByRating();
                    break;
                case 5:
                    deleteFeedback();
                    break;
                case 6:
                    saveFeedback();
                    break;
                case 7:
                    saveFeedback();
                    System.out.println("Thank you come again");
                    break;
                default:
                    System.out.println("Invalid option. Choose from the menu.");
                    break;
            }
        } catch (NumberFormatException e) {
            System.out.println("Invalid input. Please enter a number from the menu.");
            number = -1;
        }
    } while (number != 7);

    sc.close();
}
}