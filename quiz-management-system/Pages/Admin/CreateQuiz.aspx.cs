using System;
using QuizManagementSystem.Data;

namespace QuizManagementSystem.Pages.Admin
{
    public partial class CreateQuiz : AdminPage
    {
        private const string CreatedNotice = "CreateQuiz.CreatedNotice";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack && Equals(Session[CreatedNotice], true))
            {
                Session.Remove(CreatedNotice);
                QuizSaveNotice.Visible = true;
            }
        }

        protected void SaveQuiz(object sender, EventArgs e)
        {
            if (!IsValid)
                return;

            var quiz = QuizForm.Parse(Request.Form);
            if (quiz == null)
            {
                QuizError.Visible = true;
                return;
            }

            QuizWriter.Create(quiz);
            Session[CreatedNotice] = true;
            Response.Redirect("~/Pages/Admin/CreateQuiz");
        }
    }
}
