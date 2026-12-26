using System;
using System.Collections.Specialized;
using System.Linq;
using QuizManagementSystem.Models;

namespace QuizManagementSystem.Pages.Admin
{
    internal static class QuizForm
    {
        internal static QuizDraft Parse(NameValueCollection form)
        {
            var title = form["quizTitle"];
            var description = form["quizDesc"];
            if (string.IsNullOrWhiteSpace(title) || title.Length > 255 || string.IsNullOrWhiteSpace(description)
                || !int.TryParse(form["quizTime"], out var minutes) || minutes < 1 || minutes > int.MaxValue / 60)
                return null;

            var quiz = new QuizDraft { Title = title, Description = description, Minutes = minutes };
            for (int number = 1; number <= 10; number++)
            {
                var text = form["quest" + number];
                if (text == null)
                    continue;

                var group = "q" + number;
                var options = Enumerable.Range(1, 3).Select(i => form[group + "o" + i]).ToArray();
                var correct = Array.IndexOf(new[] { "RadioButton1", "RadioButton2", "RadioButton3" }, form[group]);
                if (number != quiz.Questions.Count + 1 || string.IsNullOrWhiteSpace(text) || correct < 0
                    || options.Any(option => string.IsNullOrWhiteSpace(option) || option.Length > 255))
                    return null;

                quiz.Questions.Add(new QuestionDraft { Text = text, Options = options, CorrectIndex = correct });
            }

            return quiz.Questions.Count > 0 && form["quest11"] == null ? quiz : null;
        }
    }
}
