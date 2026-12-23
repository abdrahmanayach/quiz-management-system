using System;
using System.Diagnostics;

namespace QuizManagementSystem
{
    public partial class Success : System.Web.UI.Page
    {

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["isAdmin"] == null || (bool)Session["isAdmin"])
            {
                Response.Redirect("Login.aspx");
            }

            Debug.WriteLine(Request.Form);

            scoreLabel.Text = Request.QueryString["score"];
            countLabel.Text = Request.QueryString["count"];

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Response.Redirect("Login.aspx");
        }
    }
}