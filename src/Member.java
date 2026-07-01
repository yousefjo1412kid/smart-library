public abstract class Member {

    protected String name;
    protected int age;
    protected int id;
    protected String email;
    protected String password;
    protected double unpaidFines;
    protected int borrowedBooks;

    public Member(String name, int age, int id, String email, String password) {
        this.name = name;
        this.age = age;
        this.id = id;
        this.email = email;
        this.password = password;
    }

    public String getName() {
        return name;
    }

    public int getId() {
        return id;
    }

    public double getUnpaidFines() {
        return unpaidFines;
    }

    public int getBorrowedBooks() {
        return borrowedBooks;
    }

    public abstract int getBorrowLimit();

    public boolean canBorrow() {
        return unpaidFines == 0 && borrowedBooks < getBorrowLimit();
    }

    public void borrowBook() {
        borrowedBooks++;
    }

    public void returnBook() {
        if (borrowedBooks > 0) {
            borrowedBooks--;
        }
    }

    public void addFine(double amount) {
        unpaidFines += amount;
    }

    public void payFines() {
        unpaidFines = 0;
    }
}