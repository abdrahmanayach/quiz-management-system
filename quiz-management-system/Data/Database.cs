using System.Configuration;
using System.Data.SqlClient;

namespace QuizManagementSystem.Data
{
    internal static class Database
    {
        internal static SqlConnection CreateConnection()
        {
            return new SqlConnection(ConfigurationManager.ConnectionStrings["QuizDatabase"].ConnectionString);
        }
    }
}
