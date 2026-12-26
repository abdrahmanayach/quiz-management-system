using System.Web.UI;
using System.Web.UI.WebControls;

namespace QuizManagementSystem.Pages.Student
{
    public partial class Home : StudentPage
    {
        protected string CurrentSortDirection(string column)
        {
            if (string.IsNullOrEmpty(column) || GridView1.SortExpression != column) return "";
            return GridView1.SortDirection == SortDirection.Ascending ? "ascending" : "descending";
        }
    }
}
