using QuizManagementSystem.Security;
using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using QuizManagementSystem.Data;

namespace QuizManagementSystem.Pages.Admin
{
    public partial class AddStudent : AdminPage
    {
        protected void SaveStudent(object sender, EventArgs e)
        {
            var username = StudentName.Text.Trim();
            var password = StudentPassword.Text;
            if (username.Length == 0 || username.Length > StudentName.MaxLength
                || string.IsNullOrWhiteSpace(password) || password.Length > StudentPassword.MaxLength)
            {
                AccountFeedback.Text = "Enter a valid username and password.";
                AccountFeedback.Visible = true;
                return;
            }

            UserRepository.AddStudent(username, password);
            GridView1.DataBind();
            StudentName.Text = string.Empty;
            StudentPassword.Text = string.Empty;
            AccountFeedback.Visible = false;
            StudentSaveMessage.Text = "Student added";
            StudentSaveNotice.Visible = true;
        }

        private PageStatePersister accountPageState;

        protected override PageStatePersister PageStatePersister
        {
            get
            {
                return accountPageState ?? (accountPageState = new SessionPageStatePersister(this));
            }
        }

        protected void AccountChangeCompleted(object sender, SqlDataSourceStatusEventArgs args)
        {
            AccountFeedback.Text = "";
            var databaseError = args.Exception as System.Data.SqlClient.SqlException;
            if (databaseError != null && databaseError.Number == 547)
            {
                args.ExceptionHandled = true;
                AccountFeedback.Text = "This account has linked quiz results or submitted answers and cannot be deleted.";
            }
            else if (args.Exception == null && args.AffectedRows == 0)
            {
                AccountFeedback.Text = "This account changed after you opened it. Reload the page and try again.";
            }

            AccountFeedback.Visible = AccountFeedback.Text.Length > 0;
        }

        protected void PrepareAccountUpdate(object sender, SqlDataSourceCommandEventArgs args)
        {
            var row = GridView1.Rows[GridView1.EditIndex];
            var password = ((TextBox)row.FindControl("txtPassword")).Text;
            if (password.Length > 255 || (password.Length > 0 && string.IsNullOrWhiteSpace(password)))
            {
                args.Cancel = true;
                AccountFeedback.Text = "Enter a valid password or leave it blank to keep the current one.";
                AccountFeedback.Visible = true;
                return;
            }

            args.Command.Parameters["@password_hash"].Value = password.Length == 0
                ? (object)DBNull.Value
                : PasswordHasher.Hash(password);
        }

        protected void AccountUpdated(object sender, SqlDataSourceStatusEventArgs args)
        {
            AccountChangeCompleted(sender, args);
            if (args.Exception == null && args.AffectedRows > 0)
            {
                StudentSaveMessage.Text = "Student updated";
                StudentSaveNotice.Visible = true;
            }
        }
    }
}
