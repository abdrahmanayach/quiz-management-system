using System;
using System.Data.SqlClient;
using System.Diagnostics;
using System.Web.UI.WebControls;
using Microsoft.SqlServer.Server;
using QuizManagementSystem;


namespace Project
{
    public partial class WebForm1 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["isAdmin"] != null)
            {
                if ((bool)Session["isAdmin"])
                {
                    Response.Redirect("Dashboard.aspx");
                } else
                {
                    Response.Redirect("Home.aspx");
                }
            }
        }
        protected void Button1_Click(object sender, EventArgs e)
        {
            SqlConnection conn = DBHelper.GetConnection();
            conn.Open();

            string selectQuery = "SELECT * FROM users WHERE username = @Username";

            SqlCommand cmd = new SqlCommand(selectQuery, conn);
            cmd.Parameters.AddWithValue("@Username", txtUsername.Text);

            SqlDataReader reader = cmd.ExecuteReader();


            if (reader.Read() && reader["password"].ToString() == txtPass.Text)
            {

                int id = Convert.ToInt32(reader["id"].ToString());
                string username = reader["username"].ToString();
                bool isAdmin = Convert.ToBoolean(reader["is_admin"]);

                Session["id"] = id;
                Session["username"] = username;
                Session["isAdmin"] = isAdmin;

                Response.Redirect("Dashboard.aspx");
            }
            else
            {
                labelMsg.Text = "Wrong credentails.";
            }

           
        }

        protected void txtPass_TextChanged(object sender, EventArgs e)
        {

        }

       
    }

        
    }