using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Project
{
    public partial class MainPage : System.Web.UI.Page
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
        protected void btnLogout_Click(object sender, EventArgs e)
        {

            Session.Clear();
            Response.Redirect("Login.aspx");

            
        }

        protected void btnLogout_Click1(object sender, EventArgs e)
        {
            Session.Clear();
        }

        protected void bntAddStudent_Click(object sender, EventArgs e)
        {

        }

        protected void btnNewTest_Click(object sender, EventArgs e)
        {

        }

        protected void Button2_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Response.Redirect("Login.aspx");

        }
    }
}