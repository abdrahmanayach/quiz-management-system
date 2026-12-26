using System.Collections.Specialized;
using System.Data;
using System.Linq;

namespace QuizManagementSystem.Services
{
    internal static class QuizScorer
    {
        internal static int Score(DataTable questions, NameValueCollection answers)
        {
            return questions.AsEnumerable().Count(question =>
            {
                var answer = answers["Question_" + question["id"]];
                return question.GetChildRows("Choices").Any(option =>
                    option.Field<bool?>("is_correct") == true && option["option_id"].ToString() == answer);
            });
        }
    }
}
