<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Success.aspx.cs" Inherits="QuizManagementSystem.Pages.Student.Success" %>
<%@ Register Src="~/Controls/SignOut.ascx" TagPrefix="quiz" TagName="SignOut" %>
<!doctype html>
<html lang="en">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Quiz submitted | Quiz Management</title>
    <link runat="server" href="~/Content/bootstrap.min.css" rel="stylesheet" />
    <link runat="server" href="~/Content/Quiz.css" rel="stylesheet" />
</head>
<body class="quiz-ui">
    <form id="form1" runat="server">
        <header class="student-header">
            <div class="student-header__inner">
                <div class="quiz-brand"><span class="brand-mark" aria-hidden="true"></span> Quiz Management</div>
                <quiz:SignOut ID="SignOutControl" runat="server" />
            </div>
        </header>
        <main class="quiz-complete">
            <section class="quiz-panel quiz-complete__card" aria-labelledby="complete-heading">
                <span class="quiz-check" aria-hidden="true"></span>
                <h1 id="complete-heading">Quiz submitted</h1>
                <div>
                    <p class="quiz-complete__label">Your score</p>
                    <span class="quiz-complete__score"><asp:Label ID="scoreLabel" runat="server" /> / <asp:Label ID="countLabel" runat="server" /></span>
                </div>
                <asp:HyperLink ID="BackToQuizzes" runat="server" Text="Back to quizzes" NavigateUrl="~/Pages/Student/Home.aspx" CssClass="quiz-button w-100" />
            </section>
        </main>
    </form>
</body>
</html>
