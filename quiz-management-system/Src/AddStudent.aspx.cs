using System;
using System.Data.SqlClient;
using QuizManagementSystem;


namespace Project
{
    public partial class AddStudent : System.Web.UI.Page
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

        protected void Button1_Click(object sender, EventArgs e)
        {
            SqlConnection conn = DBHelper.GetConnection();
            string InsertQuery = "INSERT INTO users (username, password) VALUES ('" + stdname.Text + "', '" + labelPass.Text + "')";
            conn.Open();
            SqlCommand cmd = new SqlCommand(InsertQuery, conn);
            cmd.ExecuteNonQuery();
            conn.Close();

        }
         
   
    protected void GridView1_SelectedIndexChanged(object sender, EventArgs e)
        {

        }
    }

}


