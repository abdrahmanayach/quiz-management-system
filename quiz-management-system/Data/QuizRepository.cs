using System.Data;
using System.Data.SqlClient;

namespace QuizManagementSystem.Data
{
    internal static class QuizRepository
    {
        internal static DataSet Load(int quizId)
        {
            const string sql = @"SELECT title, [description], [time] FROM dbo.Quiz WHERE id = @id;
                                 SELECT id, question_text FROM dbo.Questions WHERE quiz_id = @id ORDER BY id;
                                 SELECT o.question_id, o.option_id, o.option_text, o.is_correct
                                 FROM dbo.[Options] o JOIN dbo.Questions q ON q.id = o.question_id
                                 WHERE q.quiz_id = @id ORDER BY o.option_id";
            using (var connection = Database.CreateConnection())
            using (var adapter = new SqlDataAdapter(sql, connection))
            {
                adapter.SelectCommand.Parameters.Add("@id", SqlDbType.Int).Value = quizId;
                adapter.TableMappings.Add("Table", "Quiz");
                adapter.TableMappings.Add("Table1", "Questions");
                adapter.TableMappings.Add("Table2", "Options");
                var data = new DataSet();
                adapter.Fill(data);
                data.Relations.Add("Choices", data.Tables["Questions"].Columns["id"], data.Tables["Options"].Columns["question_id"]);
                return data;
            }
        }

        internal static void SaveResult(int quizId, int userId, int score)
        {
            const string sql = "INSERT INTO dbo.Result (quiz_id, user_id, score) VALUES (@quizId, @userId, @score)";
            using (var connection = Database.CreateConnection())
            using (var command = new SqlCommand(sql, connection))
            {
                command.Parameters.Add("@quizId", SqlDbType.Int).Value = quizId;
                command.Parameters.Add("@userId", SqlDbType.Int).Value = userId;
                command.Parameters.Add("@score", SqlDbType.Int).Value = score;
                connection.Open();
                command.ExecuteNonQuery();
            }
        }
    }
}
