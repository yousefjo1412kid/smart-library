import java.sql.*;
import java.util.*;
import java.util.Date;

public class BorrowRecordDAO {

    public void saveBorrowRecord(BorrowRecord record) {

        String sql = """
            INSERT INTO borrowrecord 
            (member_id, book_id, borrow_date, due_date, return_date, fine_amount, is_paid, is_book_returned)
            VALUES (?, ?, ?, ?, NULL, 0, 0, 0)
        """;

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, record.getMember().getId());
            stmt.setInt(2, Integer.parseInt(record.getBook().getIsbn())); // لو isbn مش int عدله
            stmt.setDate(3, java.sql.Date.valueOf(record.getBorrowDate()));
            stmt.setDate(4, java.sql.Date.valueOf(record.getDueDate()));

            stmt.executeUpdate();

        } catch (Exception e) {
            throw new RuntimeException(e);
        }
    }

    public List<String> getAllBorrowRecords() {

        List<String> records = new ArrayList<>();

        String sql = "SELECT * FROM borrowrecord";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {

            while (rs.next()) {

                int memberId = rs.getInt("member_id");
                int bookId = rs.getInt("book_id");
                Date borrowDate = rs.getDate("borrow_date");
                Date dueDate = rs.getDate("due_date");

                records.add("Member " + memberId +
                        " borrowed Book " + bookId +
                        " on " + borrowDate +
                        " due " + dueDate);
            }

        } catch (Exception e) {
            throw new RuntimeException(e);
        }

        return records;
    }
}