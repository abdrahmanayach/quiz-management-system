using System.Configuration;
using System.Data.SqlClient;

namespace QuizManagementSystem
{
    public class DBHelper
    {
        public static SqlConnection GetConnection()
        {
            return new SqlConnection(ConfigurationManager.ConnectionStrings["test"].ConnectionString);
        }
    }
}
