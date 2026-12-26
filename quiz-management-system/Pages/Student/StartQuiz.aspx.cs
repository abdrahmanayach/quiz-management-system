using System;
using System.Data;
using QuizManagementSystem.Data;
using QuizManagementSystem.Services;

namespace QuizManagementSystem.Pages.Student
{
    public partial class StartQuiz : StudentPage
    {
        private int quizId;
        private DataTable questions;
        protected int TimeInSeconds { get; private set; }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!int.TryParse(Request.QueryString["id"], out quizId) || quizId <= 0)
                Response.Redirect("~/Pages/Student/Home");

            var data = QuizRepository.Load(quizId);
            var quizzes = data.Tables["Quiz"];
            if (quizzes.Rows.Count == 0)
                Response.Redirect("~/Pages/Student/Home");

            var quiz = quizzes.Rows[0];
            var minutes = (int)quiz["time"];
            if (minutes <= 0 || minutes > int.MaxValue / 60)
                Response.Redirect("~/Pages/Student/Home");

            questions = data.Tables["Questions"];
            TimeInSeconds = minutes * 60;
            quizTitle.Text = Server.HtmlEncode(quiz["title"].ToString());
            quizDesc.Text = Server.HtmlEncode(quiz["description"].ToString());
            timeLabel.Text = minutes.ToString("00") + ":00";
            QuestionList.DataSource = questions;
            QuestionList.DataBind();
        }

        protected void SubmitAnswers(object sender, EventArgs e)
        {
            int score = QuizScorer.Score(questions, Request.Form);
            QuizRepository.SaveResult(quizId, UserId, score);
            Session["LastScore"] = score;
            Session["LastQuestionCount"] = questions.Rows.Count;
            Response.Redirect("~/Pages/Student/Success");
        }
    }
}
