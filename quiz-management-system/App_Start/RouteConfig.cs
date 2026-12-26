using System.Web.Routing;
using Microsoft.AspNet.FriendlyUrls;

namespace QuizManagementSystem
{
    public static class RouteConfig
    {
        public static void RegisterRoutes(RouteCollection routes)
        {
            RegisterLegacyPage(routes, "Admin", "Dashboard");
            RegisterLegacyPage(routes, "Admin", "AllQuizzes");
            RegisterLegacyPage(routes, "Admin", "AddStudent");
            RegisterLegacyPage(routes, "Admin", "CreateQuiz");
            RegisterLegacyPage(routes, "Admin", "QuizQuestions");
            RegisterLegacyPage(routes, "Admin", "Results");
            RegisterLegacyPage(routes, "Student", "Home");
            RegisterLegacyPage(routes, "Student", "StartQuiz");
            RegisterLegacyPage(routes, "Student", "Success");
            RegisterLegacyPage(routes, "Account", "Login");

            routes.EnableFriendlyUrls(new FriendlyUrlSettings { AutoRedirectMode = RedirectMode.Permanent });
        }

        private static void RegisterLegacyPage(RouteCollection routes, string role, string page)
        {
            var path = $"~/Pages/{role}/{page}.aspx";
            routes.MapPageRoute(page, "Src/" + page, path);
            routes.MapPageRoute(page + "AsPx", "Src/" + page + ".aspx", path);
        }
    }
}
