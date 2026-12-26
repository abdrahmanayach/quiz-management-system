using System.Web.UI;
using System.Web.UI.WebControls;

namespace QuizManagementSystem.Pages.Admin
{
    public partial class QuizQuestions : AdminPage
    {
        protected void QuestionChangeCompleted(object sender, SqlDataSourceStatusEventArgs args)
        {
            QuestionFeedback.Text = "";
            var databaseError = args.Exception as System.Data.SqlClient.SqlException;
            if (databaseError != null && databaseError.Number == 547)
            {
                args.ExceptionHandled = true;
                QuestionFeedback.Text = "This change is blocked by linked quiz or answer records.";
            }
            else if (args.Exception == null && args.AffectedRows == 0)
            {
                QuestionFeedback.Text = "This question changed after you opened it. Reload the page and try again.";
            }

            QuestionFeedback.Visible = QuestionFeedback.Text.Length > 0;
        }

        protected void QuestionUpdated(object sender, SqlDataSourceStatusEventArgs args)
        {
            QuestionChangeCompleted(sender, args);
            QuestionSaveNotice.Visible = args.Exception == null && args.AffectedRows > 0;
        }
    }
}
