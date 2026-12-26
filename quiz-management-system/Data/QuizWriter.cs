using System;
using System.Data;
using System.Data.SqlClient;
using QuizManagementSystem.Models;

namespace QuizManagementSystem.Data
{
    internal static class QuizWriter
    {
        internal static void Create(QuizDraft quiz)
        {
            using (var connection = Database.CreateConnection())
            {
                connection.Open();
                using (var transaction = connection.BeginTransaction())
                {
                    int quizId = InsertQuiz(transaction, quiz);
                    foreach (var question in quiz.Questions)
                    {
                        int questionId = InsertQuestion(transaction, quizId, question);
                        for (int i = 0; i < question.Options.Length; i++)
                            InsertOption(transaction, questionId, question.Options[i], i == question.CorrectIndex);
                    }
                    transaction.Commit();
                }
            }
        }

        private static int InsertQuiz(SqlTransaction transaction, QuizDraft quiz)
        {
            const string sql = @"INSERT INTO dbo.Quiz (title, [description], [time])
                                 OUTPUT INSERTED.id VALUES (@title, @description, @minutes)";
            using (var command = new SqlCommand(sql, transaction.Connection, transaction))
            {
                command.Parameters.Add("@title", SqlDbType.VarChar, 255).Value = quiz.Title;
                command.Parameters.Add("@description", SqlDbType.NVarChar, -1).Value = quiz.Description;
                command.Parameters.Add("@minutes", SqlDbType.Int).Value = quiz.Minutes;
                return (int)command.ExecuteScalar();
            }
        }

        private static int InsertQuestion(SqlTransaction transaction, int quizId, QuestionDraft question)
        {
            const string sql = @"INSERT INTO dbo.Questions (quiz_id, question_text)
                                 OUTPUT INSERTED.id VALUES (@quizId, @text)";
            using (var command = new SqlCommand(sql, transaction.Connection, transaction))
            {
                command.Parameters.Add("@quizId", SqlDbType.Int).Value = quizId;
                command.Parameters.Add("@text", SqlDbType.NVarChar, -1).Value = question.Text;
                return (int)command.ExecuteScalar();
            }
        }

        private static void InsertOption(SqlTransaction transaction, int questionId, string text, bool correct)
        {
            const string sql = @"INSERT INTO dbo.[Options] (question_id, option_text, is_correct)
                                 VALUES (@questionId, @text, @correct)";
            using (var command = new SqlCommand(sql, transaction.Connection, transaction))
            {
                command.Parameters.Add("@questionId", SqlDbType.Int).Value = questionId;
                command.Parameters.Add("@text", SqlDbType.NVarChar, 255).Value = text;
                command.Parameters.Add("@correct", SqlDbType.Bit).Value = correct;
                command.ExecuteNonQuery();
            }
        }
    }
}
