using System;
using System.Web.UI;

namespace QuizManagementSystem.Pages
{
    public abstract class AuthenticatedPage : Page
    {
        protected abstract bool RequiresAdmin { get; }
        protected int UserId => (int)Session["id"];

        protected override void OnPreInit(EventArgs e)
        {
            var isAdmin = Session["isAdmin"] as bool?;
            if (!isAdmin.HasValue || !(Session["id"] is int))
                Response.Redirect("~/Pages/Account/Login");

            if (isAdmin.Value != RequiresAdmin)
                Response.Redirect(HomeUrl(isAdmin.Value));

            base.OnPreInit(e);
        }

        internal static string HomeUrl(bool isAdmin)
        {
            return isAdmin ? "~/Pages/Admin/Dashboard" : "~/Pages/Student/Home";
        }
    }

    public abstract class AdminPage : AuthenticatedPage
    {
        protected override bool RequiresAdmin => true;
    }

    public abstract class StudentPage : AuthenticatedPage
    {
        protected override bool RequiresAdmin => false;
    }
}
