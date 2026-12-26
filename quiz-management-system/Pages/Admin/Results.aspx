<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Results.aspx.cs" Inherits="QuizManagementSystem.Pages.Admin.Results" %>
<%@ Register Src="~/Controls/AdminNavigation.ascx" TagPrefix="quiz" TagName="AdminNavigation" %>
<%@ Register Src="~/Controls/SignOut.ascx" TagPrefix="quiz" TagName="SignOut" %>
<!doctype html>
<html lang="en">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Results | Quiz Management</title>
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
                        <h1>Results</h1>
                        <p class="lede">Review scores from submitted quizzes.</p>
                    </div>
                </div>
                <div class="quiz-panel">
                    <div class="quiz-table-wrap">
                    <asp:GridView ID="GridView1" runat="server" CssClass="quiz-table" GridLines="None" UseAccessibleHeader="True" AutoGenerateColumns="False" DataSourceID="SqlDataSource1" >
                        <PagerStyle CssClass="quiz-table__pager" />
                        <EmptyDataRowStyle CssClass="quiz-table__empty" />
                        <EmptyDataTemplate>No quiz results have been submitted yet.</EmptyDataTemplate>
                        <Columns>
                            <asp:BoundField DataField="title" HeaderText="Quiz" SortExpression="title" />
                            <asp:BoundField DataField="username" HeaderText="Student" SortExpression="username" />
                            <asp:TemplateField HeaderText="Score" SortExpression="score">
                                <ItemTemplate><span class="result-pill"><%#: Eval("score") %></span></ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                    </asp:GridView>
                </div>
                </div>
                <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:QuizDatabase %>" SelectCommand="SELECT title, username, score FROM result r, users u, quiz q where r.user_id = u.id and r.quiz_id = q.id;"></asp:SqlDataSource>
            </main>
        </div>
    </form>
</body>
</html>
