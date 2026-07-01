public class Library {

    private BorrowRecordDAO borrowRecordDAO = new BorrowRecordDAO();

    public BorrowRecord borrowBook(Member member, Book book) {

        if (member == null || book == null) {
            throw new IllegalArgumentException("Member or Book cannot be null");
        }

        if (!book.isAvailable()) {
            throw new IllegalStateException("Book unavailable");
        }

        if (!member.canBorrow()) {
            throw new IllegalStateException("Member cannot borrow");
        }

        member.borrowBook();
        book.borrowBook();

        BorrowRecord record = new BorrowRecord(member, book);

        borrowRecordDAO.saveBorrowRecord(record);

        return record;
    }
}