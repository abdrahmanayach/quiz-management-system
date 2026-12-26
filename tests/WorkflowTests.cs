using System;
using System.Collections.Specialized;
using System.Data.SqlClient;
using System.IO;
using QuizManagementSystem.Data;
using QuizManagementSystem.Models;
using QuizManagementSystem.Security;
using QuizManagementSystem.Services;

internal static class WorkflowTests
{
    private static void Check(bool passed, string description)
    {
        if (!passed)
            throw new InvalidOperationException(description);

        Console.WriteLine("PASS " + description);
    }

    private static void Main(string[] args)
    {
        var password = Guid.NewGuid().ToString("N");
        var hash = PasswordHasher.Hash(password);
        Check(hash.Length <= 255 && !hash.Contains(password), "Password storage format");
        Check(hash != PasswordHasher.Hash(password), "Independent salts");
        Check(PasswordHasher.Verify(password, hash), "Valid password");
        Check(!PasswordHasher.Verify("incorrect", hash), "Wrong password");
        Check(!PasswordHasher.Verify(password, password), "Reject plaintext");
        Check(!PasswordHasher.Verify(password, "pbkdf2-sha256$600000$bad$bad"), "Reject malformed hash");

        if (args.Length == 0)
            return;

        using (var connection = Database.CreateConnection())
        {
            var database = connection.Database;
            if (!System.Text.RegularExpressions.Regex.IsMatch(database, "^QuizTest_[a-f0-9]{32}$"))
                throw new InvalidOperationException("Expected an isolated test database.");

            var builder = new SqlConnectionStringBuilder(connection.ConnectionString) { InitialCatalog = "master" };
            using (var master = new SqlConnection(builder.ConnectionString))
            {
                master.Open();
                Execute(master, "CREATE DATABASE [" + database + "]");
                try
                {
                    connection.Open();
                    var script = File.ReadAllText(args[0]);
                    var schema = script.Substring(script.IndexOf("SET XACT_ABORT", StringComparison.Ordinal));
                    Execute(connection, schema.Substring(0, schema.LastIndexOf("GO", StringComparison.Ordinal)));
                    PasswordMigration.Run();
                    Execute(connection, "EXEC sys.sp_rename N'dbo.users.password_hash', N'password', N'COLUMN'");
                    using (var insert = new SqlCommand("INSERT INTO dbo.users(username,[password],is_admin) VALUES ('admin',@p,1)", connection))
                    {
                        insert.Parameters.AddWithValue("@p", password);
                        insert.ExecuteNonQuery();
                    }

                    PasswordMigration.Run();
                    PasswordMigration.Run();
                    Check(UserRepository.Authenticate("admin", password)?.IsAdmin == true, "Existing administrator login after repeated migration");
                    UserRepository.AddStudent("O'Brien", password);
                    var student = UserRepository.Authenticate("O'Brien", password);
                    Check(student?.IsAdmin == false, "New student login");
                    Check(!UserRepository.Authenticate("O'Brien", "wrong").HasValue, "Incorrect login rejected");

                    var draft = new QuizDraft { Title = "Test's quiz", Description = "Sample", Minutes = 5 };
                    draft.Questions.Add(new QuestionDraft { Text = "One?", Options = new[] { "A", "B", "C" }, CorrectIndex = 1 });
                    QuizWriter.Create(draft);
                    var quiz = QuizRepository.Load(1);
                    var answers = new NameValueCollection { { "Question_1", "2" }, { "Question_2", "3" } };
                    var score = QuizScorer.Score(quiz.Tables["Questions"], answers);
                    Check(score == 1, "Create, load and grade quiz");
                    QuizRepository.SaveResult(1, student.Value.Id, score);
                    using (var results = new SqlCommand("SELECT COUNT(*) FROM dbo.Result WHERE score=1 AND quiz_id=1 AND user_id=2", connection))
                        Check((int)results.ExecuteScalar() == 1, "Student result persisted");
                }
                finally
                {
                    connection.Close();
                    SqlConnection.ClearAllPools();
                    Execute(master, "DROP DATABASE [" + database + "]");
                }
            }
        }
    }

    private static void Execute(SqlConnection connection, string sql)
    {
        using (var command = new SqlCommand(sql, connection))
            command.ExecuteNonQuery();
    }
}
