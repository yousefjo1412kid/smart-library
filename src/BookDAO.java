import java.sql.*;
import java.util.*;

public class BookDAO {

    public List<Book> getAllBooks() {

        List<Book> books = new ArrayList<>();

        String query = "SELECT * FROM books";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(query);
             ResultSet rs = stmt.executeQuery()) {

            while (rs.next()) {

                String isbn = rs.getString("isbn");
                String title = rs.getString("title");
                String author = rs.getString("author");
                int total = rs.getInt("total_quantity");
                int available = rs.getInt("available_quantity");

                Book book = new Book(isbn, title, author, "General", total);
                book.setAvailableCopies(available);

                books.add(book);
            }

        } catch (Exception e) {
            throw new RuntimeException(e);
        }

        return books;
    }
}