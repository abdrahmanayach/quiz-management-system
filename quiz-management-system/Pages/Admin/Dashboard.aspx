<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="QuizManagementSystem.Pages.Admin.Dashboard" %>
<%@ Register Src="~/Controls/AdminNavigation.ascx" TagPrefix="quiz" TagName="AdminNavigation" %>
<%@ Register Src="~/Controls/SignOut.ascx" TagPrefix="quiz" TagName="SignOut" %>
<!doctype html>
<html lang="en">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Dashboard | Quiz Management</title>
    <link runat="server" href="~/Content/bootstrap.min.css" rel="stylesheet" />
    <link runat="server" href="~/Content/Quiz.css" rel="stylesheet" />
</head>
<body class="quiz-ui">
    <form id="form1" runat="server">
        <div class="admin-layout">
            <aside class="admin-rail">
                <quiz:AdminNavigation ID="AdminNav" runat="server" />
            </aside>
            <main class="admin-main" id="main-content">
                <div class="admin-page-tools">
                    <quiz:SignOut ID="SignOutControl" runat="server" />
                </div>
                <div class="page-heading">
                    <div>
                        <h1>Dashboard</h1>
                        <p class="lede">Manage quizzes, students, and results.</p>
                    </div>
                </div>
                <div class="dashboard-grid">
                    <a class="quiz-panel dashboard-card" href='<%= ResolveUrl("~/Pages/Admin/CreateQuiz.aspx") %>'>
                        <span class="quiz-glyph" aria-hidden="true"><span class="quiz-icon quiz-icon--create"></span></span>
                        <div><h2>Create quiz</h2><p class="lede">Set a time limit and write questions.</p></div>
                        <span class="quiz-arrow" aria-hidden="true"></span>
                    </a>
                    <a class="quiz-panel dashboard-card" href='<%= ResolveUrl("~/Pages/Admin/AllQuizzes.aspx") %>'>
                        <span class="quiz-glyph" aria-hidden="true"><span class="quiz-icon quiz-icon--quizzes"></span></span>
                        <div><h2>All quizzes</h2><p class="lede">Browse quizzes and review their questions.</p></div>
                        <span class="quiz-arrow" aria-hidden="true"></span>
                    </a>
                    <a class="quiz-panel dashboard-card" href='<%= ResolveUrl("~/Pages/Admin/AddStudent.aspx") %>'>
                        <span class="quiz-glyph" aria-hidden="true"><span class="quiz-icon quiz-icon--people"></span></span>
                        <div><h2>Students</h2><p class="lede">Add students and manage accounts.</p></div>
                        <span class="quiz-arrow" aria-hidden="true"></span>
                    </a>
                    <a class="quiz-panel dashboard-card" href='<%= ResolveUrl("~/Pages/Admin/Results.aspx") %>'>
                        <span class="quiz-glyph" aria-hidden="true"><span class="quiz-icon quiz-icon--results"></span></span>
                        <div><h2>Results</h2><p class="lede">Review scores from submitted quizzes.</p></div>
                        <span class="quiz-arrow" aria-hidden="true"></span>
                    </a>
                </div>
            </main>
        </div>
    </form>
</body>
</html>
