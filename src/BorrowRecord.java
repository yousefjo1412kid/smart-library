import java.time.LocalDate;
import java.time.temporal.ChronoUnit;

public class BorrowRecord {

    private Member member;
    private Book book;
    private LocalDate borrowDate;
    private LocalDate dueDate;
    private LocalDate returnDate;

    public BorrowRecord(Member member, Book book) {
        this.member = member;
        this.book = book;
        this.borrowDate = LocalDate.now();
        this.dueDate = borrowDate.plusDays(14);
    }

    public Member getMember() {
        return member;
    }

    public Book getBook() {
        return book;
    }

    public LocalDate getBorrowDate() {
        return borrowDate;
    }

    public LocalDate getDueDate() {
        return dueDate;
    }

    public LocalDate getReturnDate() {
        return returnDate;
    }

    public void returnBook() {
        this.returnDate = LocalDate.now();

        book.returnBook();
        member.returnBook();

        long lateDays = ChronoUnit.DAYS.between(dueDate, returnDate);

        if (lateDays > 0) {
            member.addFine(lateDays * 5);
        }
    }
}