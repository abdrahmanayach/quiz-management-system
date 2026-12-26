using QuizManagementSystem.Security;
using System.Data;
using System.Data.SqlClient;

namespace QuizManagementSystem.Data
{
    internal static class UserRepository
    {
        internal static (int Id, string Username, bool IsAdmin)? Authenticate(string username, string password)
        {
            PasswordMigration.EnsureReady();
            const string sql = "SELECT id, username, password_hash, is_admin FROM dbo.users WHERE username = @username";
            using (var connection = Database.CreateConnection())
            using (var command = new SqlCommand(sql, connection))
            {
                command.Parameters.Add("@username", SqlDbType.VarChar, 255).Value = username;
                connection.Open();
                using (var reader = command.ExecuteReader())
                {
                    if (!reader.Read() || !PasswordHasher.Verify(password, reader.GetString(2)))
                        return null;

                    return (reader.GetInt32(0), reader.GetString(1), !reader.IsDBNull(3) && reader.GetBoolean(3));
                }
            }
        }

        internal static void AddStudent(string username, string password)
        {
            PasswordMigration.EnsureReady();
            const string sql = "INSERT INTO dbo.users (username, password_hash, is_admin) VALUES (@username, @hash, 0)";
            using (var connection = Database.CreateConnection())
            using (var command = new SqlCommand(sql, connection))
            {
                command.Parameters.Add("@username", SqlDbType.VarChar, 255).Value = username;
                command.Parameters.Add("@hash", SqlDbType.VarChar, 255).Value = PasswordHasher.Hash(password);
                connection.Open();
                command.ExecuteNonQuery();
            }
        }
    }
}

