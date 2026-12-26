using System.Collections.Generic;

namespace QuizManagementSystem.Models
{
    internal sealed class QuizDraft
    {
        public string Title { get; set; }
        public string Description { get; set; }
        public int Minutes { get; set; }
        public List<QuestionDraft> Questions { get; } = new List<QuestionDraft>();
    }

    internal sealed class QuestionDraft
    {
        public string Text { get; set; }
        public string[] Options { get; set; }
        public int CorrectIndex { get; set; }
    }
}
