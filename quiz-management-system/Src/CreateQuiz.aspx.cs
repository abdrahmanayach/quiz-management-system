using Newtonsoft.Json.Linq;
using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Diagnostics;
using System.Linq;
using System.Security.Cryptography;
using System.Web;
using System.Web.UI;
using System.Web.UI.HtmlControls;
using System.Web.UI.WebControls;
using static System.Net.Mime.MediaTypeNames;


namespace QuizManagementSystem
{
    public partial class NewTest : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["isAdmin"] != null)
            {
                if (!(bool)Session["isAdmin"])
                {
                    Response.Redirect("Home.aspx");
                }
            }
            else
            {
                Response.Redirect("Login.aspx");
            }
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            SqlConnection conn = DBHelper.GetConnection();
            conn.Open();

            Debug.WriteLine(Request.Form);
            string quizTitle = Request.Form["quizTitle"];
            string quizDesc = Request.Form["quizDesc"];
            string quizTime = Request.Form["quizTime"];
          
            string InsertQuery = "INSERT INTO quiz (title, description,time) VALUES ('" + quizTitle + "', '" + quizDesc + "','" + quizTime + "'); SELECT SCOPE_IDENTITY();";
            SqlCommand cmd = new SqlCommand(InsertQuery, conn);
            int quizId = Convert.ToInt32(cmd.ExecuteScalar());
      

            for (int i = 1; i <= 10; ++i)
            {
                if (Request.Form["quest" + i] == null) break;
                string questionText = Request.Form["quest" + i];

                string insertQuest = "INSERT INTO questions (quiz_id, question_text) VALUES ('" + quizId + "', '" + questionText + "'); SELECT SCOPE_IDENTITY();";
                SqlCommand questCmd = new SqlCommand(insertQuest, conn);
                int questionId = Convert.ToInt32(questCmd.ExecuteScalar());
                Debug.WriteLine(Request.Form);

                string correctAnswer = Request.Form["q" + i];
                Debug.WriteLine(correctAnswer);

                for (int j = 1; j <= 3; ++j)
                {
                    int isChecked = 0;
                        if (j == Int32.Parse(correctAnswer.Substring(correctAnswer.Length - 1))) isChecked = 1;

                        string option = Request.Form["q" + i + "o" + j];
                    string insertOption = "INSERT INTO options (question_id, option_text, is_correct) VALUES ('" + questionId + "', '" + option + "', '" + isChecked + "'); SELECT SCOPE_IDENTITY();";
                    SqlCommand optionCmd = new SqlCommand(insertOption, conn);
                    optionCmd.ExecuteNonQuery();
                }


            }
            

            conn.Close();
        

        }

        protected void labelTime_TextChanged(object sender, EventArgs e)
        {

        }

        protected void labelTime_TextChanged1(object sender, EventArgs e)
        {

        }

        protected void Button3_Click(object sender, EventArgs e)
        {

            Response.Redirect("Dashboard.aspx");
        }
    }
}

