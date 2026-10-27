import java.io.*;
import java.util.Scanner;

public class HandleFile {

    public static void main(String[] args) throws IOException {
        Write();
        Read();
        Copy();
    }

    private static void Write() throws IOException {

        try {
            BufferedWriter writer = new BufferedWriter(new FileWriter("copy.txt"));
            Scanner sc = new Scanner(System.in);
            System.out.print("Enter text to write to the file: ");
            writer.write("\n" + sc.nextLine());

            writer.close();

        } catch (Exception e) {
            System.err.println("Error : " + e.getMessage());
        }

    }

    private static void Read() throws IOException {
        try {
            BufferedReader reader = new BufferedReader(new FileReader("copy.txt"));
            System.out.println(reader.readLine());

            String line;

            while ((line = reader.readLine()) != null) {
                System.out.println(line);
            }

            reader.close();

        } catch (Exception e) {
            System.err.println("File not found : " + e.getMessage());

        }

    }

    private static void Copy() throws IOException {

        try {
            BufferedReader reader = new BufferedReader(new FileReader("copy.txt"));
            BufferedWriter writer = new BufferedWriter(new FileWriter("paste.txt"));

            String line;

            while ((line = reader.readLine()) != null) {
                writer.write(line);
                writer.newLine();
            }
            writer.close();
            reader.close();

            System.err.println("File Has Been Copied Succesfully!!");

        } catch (Exception e) {
            System.out.println("Error : " + e.getMessage());
            // TODO: handle exception
        }

    }

}
