import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class UserDAO {
    /**
     * Returns user_id if authentication succeeds, otherwise null.
     * 
     * SECURITY NOTE: This implementation uses plain text password comparison.
     * For production use, implement password hashing (e.g., BCrypt, Argon2)
     * by hashing passwords before storage and comparing hashed values during authentication.
     */
    public Integer authenticate(String username, String password) throws SQLException {
        String sql = "SELECT user_id FROM users WHERE username = ? AND password = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, username);
            ps.setString(2, password);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return rs.getInt("user_id");
                return null;
            }
        }
    }
}

