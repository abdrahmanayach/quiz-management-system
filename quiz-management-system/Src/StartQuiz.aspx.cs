    using System;
    using System.Collections.Generic;
    using System.Data;
    using System.Data.SqlClient;
    using System.Diagnostics;
    using System.Linq;
    using System.Web;
    using System.Web.UI;
    using System.Web.UI.WebControls;

    namespace QuizManagementSystem
    {
        public partial class StartQuiz : System.Web.UI.Page
        {
            public int timeInSeconds;

            protected void Page_Load(object sender, EventArgs e)
            {

                if (Session["isAdmin"] == null || (bool)Session["isAdmin"])
                {
                    Response.Redirect("Login.aspx");
                }
                string quizId = Request.QueryString["id"];

                using (SqlConnection conn = DBHelper.GetConnection())
                {
                    string query = "SELECT title, description, time FROM Quiz WHERE id = @QuizId";
                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@QuizId", quizId);
                    conn.Open();
                    SqlDataReader reader = cmd.ExecuteReader();
                    if (reader.Read())
                    {
                        string title = reader["title"].ToString();
                        string description = reader["description"].ToString();
                        int time = Int32.Parse(reader["time"].ToString());

                        timeInSeconds = time * 60;

                        quizTitle.Text = title;
                        quizDesc.Text = description;

                        string formattedTime = TimeSpan.FromMinutes(time).ToString(@"mm\:ss");
                        timeLabel.Text = formattedTime;
                    }
                }
            }

            protected void submitQuiz_Click(object sender, EventArgs e)
            {
            int count = GetQuestionCountForQuiz(Int32.Parse(Request.QueryString["id"]));
            int score = 0;

            foreach (string key in Request.Form)
            {
                if (key.StartsWith("Question_"))
                {
                    string questionIdString = key.Substring("Question_".Length);
                    int questionId;
                    if (int.TryParse(questionIdString, out questionId))
                    {
                        string selectedOption = Request.Form[key];
                        if(selectedOption == GetCorrectOptionForQuestion(questionId))
                        {
                            score++;
                        }
                    }
                }
            }

            string query = "INSERT INTO result (quiz_id, user_id, score) VALUES (@QuizId, @UserId, @Score)";
            
            using (SqlConnection conn = DBHelper.GetConnection())
            {
                conn.Open();

                SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@UserId", Session["id"]);
                    cmd.Parameters.AddWithValue("@QuizId", Int32.Parse(Request.QueryString["id"]));
                    cmd.Parameters.AddWithValue("@Score", score);

                cmd.ExecuteNonQuery();
                conn.Close();

            }


            Response.Redirect("Success.aspx?score=" + score + "&count=" + count);
        }

        protected void Repeater1_ItemDataBound(object sender, RepeaterItemEventArgs e)
            {
                if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
                {
                    DataRowView drv = e.Item.DataItem as DataRowView;
                    if (drv != null)
                    {
                        int questionId = Convert.ToInt32(drv["id"]);    
                        Repeater Repeater2 = e.Item.FindControl("Repeater2") as Repeater;

                        DataTable optionsTable = GetOptionsForQuestion(questionId);
                        Repeater2.DataSource = optionsTable;
                        Repeater2.DataBind();
                    }
                }
            }

            private DataTable GetOptionsForQuestion(int questionId)
            {
                string query = "SELECT * FROM [Options] WHERE [question_id] = @questionId";

                using (SqlConnection conn = DBHelper.GetConnection())
                {
                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@questionId", questionId);

                    DataTable optionsTable = new DataTable();
                    SqlDataAdapter adapter = new SqlDataAdapter(cmd);
                    adapter.Fill(optionsTable);

                    return optionsTable;
                }
            }

        private string GetCorrectOptionForQuestion(int questionId)
        {
            string query = "SELECT option_text FROM [Options] WHERE [question_id] = @questionId AND [is_correct] = 1"; // Assuming there's a column named "is_correct" indicating the correct option

            using (SqlConnection conn = DBHelper.GetConnection())
            {
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@questionId", questionId);

                conn.Open();
                object result = cmd.ExecuteScalar(); 
                if (result != null)
                {
                    return result.ToString(); 
                }
            }

            return null; 
        }

        private int GetQuestionCountForQuiz(int quizId)
        {
            int questionCount = 0;

            string query = "SELECT COUNT(*) FROM Questions WHERE quiz_id = @QuizId";

            using (SqlConnection conn = DBHelper.GetConnection())
            {
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@QuizId", quizId);

                conn.Open();
                questionCount = (int)cmd.ExecuteScalar(); 
            }

            return questionCount;
        }

      

           
        }
    }
