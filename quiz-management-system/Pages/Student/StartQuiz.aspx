<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="StartQuiz.aspx.cs" Inherits="QuizManagementSystem.Pages.Student.StartQuiz" %>
<!doctype html>
<html lang="en">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Take quiz | Quiz Management</title>
    <link runat="server" href="~/Content/bootstrap.min.css" rel="stylesheet" />
    <link runat="server" href="~/Content/Quiz.css" rel="stylesheet" />
</head>
<body class="quiz-ui">
    <form id="quizForm" runat="server">
        <header class="student-header"><div class="student-header__inner"><div class="quiz-brand"><span class="brand-mark" aria-hidden="true"></span> Quiz Management</div><div class="quiz-timer" data-quiz-timer data-remaining="<%= TimeInSeconds %>"><span>Time remaining</span><asp:Label ID="timeLabel" runat="server" CssClass="quiz-timer__value" /></div></div></header>
        <main class="student-main quiz-taking">
            <div class="student-heading">
                <h1><asp:Label ID="quizTitle" runat="server" /></h1>
                <p class="lede"><asp:Label ID="quizDesc" runat="server" /></p>
            </div>
            <div class="quiz-questions">
                <asp:Repeater ID="QuestionList" runat="server">
                    <ItemTemplate>
                        <fieldset class="quiz-panel quiz-question">
                            <legend class="quiz-question__legend"><span class="quiz-question__number">Question <%# Container.ItemIndex + 1 %></span><%#: Eval("question_text") %></legend>
                            <div class="quiz-question__options">
                                <asp:Repeater ID="OptionList" DataSource='<%# ((System.Data.DataRowView)Container.DataItem).CreateChildView("Choices") %>'  runat="server">
                                    <ItemTemplate>
                                        <label class="quiz-option">
                                            <input type="radio" name='<%# "Question_" + Eval("question_id") %>' value='<%# Eval("option_id") %>' />
                                            <span><%#: Eval("option_text") %></span>
                                        </label>
                                    </ItemTemplate>
                                </asp:Repeater>
                            </div>
                        </fieldset>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
            <div class="quiz-submit"><asp:Button ID="submitQuiz" runat="server" Text="Submit quiz" OnClick="SubmitAnswers" CssClass="quiz-button" /></div>
        </main>
    </form>
    <script src='<%= ResolveUrl("~/Scripts/quiz-ui.js") %>' defer></script>
</body>
</html>
