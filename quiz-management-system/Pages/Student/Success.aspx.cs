using System;

namespace QuizManagementSystem.Pages.Student
{
    public partial class Success : StudentPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["LastScore"] == null || Session["LastQuestionCount"] == null)
                Response.Redirect("~/Pages/Student/Home");

            scoreLabel.Text = Session["LastScore"].ToString();
            countLabel.Text = Session["LastQuestionCount"].ToString();
        }
    }
}
