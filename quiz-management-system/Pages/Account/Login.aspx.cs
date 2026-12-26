using System;
using System.Web.UI;
using QuizManagementSystem.Data;

namespace QuizManagementSystem.Pages.Account
{
    public partial class Login : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["isAdmin"] is bool isAdmin && Session["id"] is int)
                Response.Redirect(AuthenticatedPage.HomeUrl(isAdmin));
        }

        protected void SignIn(object sender, EventArgs e)
        {
            var username = txtUsername.Text;
            var password = txtPass.Text;
            if (username.Length > 255 || password.Length > 255 || username.Length == 0 || password.Length == 0)
            {
                labelMsg.Text = "Invalid username or password.";
                return;
            }

            var user = UserRepository.Authenticate(username, password);
            if (!user.HasValue)
            {
                labelMsg.Text = "Invalid username or password.";
                return;
            }

            Session["id"] = user.Value.Id;
            Session["username"] = user.Value.Username;
            Session["isAdmin"] = user.Value.IsAdmin;
            Response.Redirect(AuthenticatedPage.HomeUrl(user.Value.IsAdmin));
        }
    }
}
