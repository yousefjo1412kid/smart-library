import java.util.*;

public class Main {

    public static void main(String[] args) {

        MemberDAO memberDAO = new MemberDAO();
        BookDAO bookDAO = new BookDAO();
        BorrowRecordDAO borrowDAO = new BorrowRecordDAO();

        List<Member> members = memberDAO.getAllMembers();
        List<Book> books = bookDAO.getAllBooks();
        List<String> borrowRecords = borrowDAO.getAllBorrowRecords();

        System.out.println("=== MEMBERS ===");
        for (Member m : members) {
            System.out.println(
                    m.getId() + " | " +
                            m.getName() + " | " +
                            m.getClass().getSimpleName()
            );
        }

        System.out.println("\n=== BOOKS ===");
        for (Book b : books) {
            System.out.println(
                    b.getTitle() + " | " +
                            b.getAuthor() + " | available: " +
                            b.getAvailableCopies()
            );
        }

        System.out.println("\n=== BORROW RECORDS ===");
        for (String r : borrowRecords) {
            System.out.println(r);
        }
    }
}