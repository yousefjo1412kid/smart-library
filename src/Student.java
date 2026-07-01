public class Student extends Member {

    public Student(String name, int age, int id, String email, String password) {
        super(name, age, id, email, password);
    }

    @Override
    public int getBorrowLimit() {
        return 3;
    }
}