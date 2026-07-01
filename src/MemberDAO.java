import java.sql.*;
import java.util.*;

public class MemberDAO {

    public List<Member> getAllMembers() {

        List<Member> members = new ArrayList<>();

        String query = "SELECT * FROM member";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(query);
             ResultSet rs = stmt.executeQuery()) {

            while (rs.next()) {

                int id = rs.getInt("member_id");
                String name = rs.getString("name");
                int age = rs.getInt("age");
                String type = rs.getString("type");
                String email = rs.getString("user_name");
                String password = rs.getString("password");

                if (type == null) {
                    throw new RuntimeException("NULL type for member id: " + id);
                }

                Member member;

                switch (type.trim().toLowerCase()) {

                    case "student":
                        member = new Student(name, age, id, email, password);
                        break;

                    case "teacher":
                        member = new Teacher(name, age, id, email, password);
                        break;

                    case "guest":
                        member = new Guest(name, age, id, email, password);
                        break;

                    default:
                        throw new RuntimeException("Invalid type: " + type);
                }

                members.add(member);
            }

        } catch (Exception e) {
            throw new RuntimeException(e);
        }

        return members;
    }
}