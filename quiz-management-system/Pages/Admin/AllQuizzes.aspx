<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AllQuizzes.aspx.cs" Inherits="QuizManagementSystem.Pages.Admin.AllQuizzes" %>
<%@ Register Src="~/Controls/AdminNavigation.ascx" TagPrefix="quiz" TagName="AdminNavigation" %>
<%@ Register Src="~/Controls/SignOut.ascx" TagPrefix="quiz" TagName="SignOut" %>
<%@ Register Src="~/Controls/QuizPagination.ascx" TagPrefix="quiz" TagName="Pagination" %>
<!doctype html>
<html lang="en">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>All quizzes | Quiz Management</title>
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
                <div class="page-heading page-heading--actions">
                    <div>
                        <h1>All quizzes</h1>
                    </div>
                    <a class="quiz-button" href='<%= ResolveUrl("~/Pages/Admin/CreateQuiz.aspx") %>'>Create quiz</a>
                </div>
                <div class="quiz-panel">
                    <div class="quiz-table-wrap">
                    <asp:GridView ID="GridView1" runat="server" CssClass="quiz-table" GridLines="None" UseAccessibleHeader="True" AutoGenerateColumns="False" DataSourceID="SqlDataSource1" AllowPaging="True" AllowSorting="True" DataKeyNames="id">
                        <PagerStyle CssClass="quiz-table__pager" />
                        <PagerTemplate><quiz:Pagination ID="Pager" runat="server" /></PagerTemplate>
                        <EmptyDataRowStyle CssClass="quiz-table__empty" />
                        <EmptyDataTemplate>No quizzes have been created yet.</EmptyDataTemplate>
                        <Columns>
                            <asp:BoundField DataField="id" HeaderText="ID" InsertVisible="False" ReadOnly="True" SortExpression="id" />
                            <asp:BoundField DataField="title" HeaderText="Quiz" SortExpression="title" />
                            <asp:BoundField DataField="description" HeaderText="Description" SortExpression="description" />
                            <asp:TemplateField HeaderText="Actions">
                                <ItemTemplate>
                                    <a class="quiz-button quiz-button--quiet quiz-arrow-link quiz-table-action" href='<%# ResolveUrl(Eval("id", "~/Pages/Admin/QuizQuestions.aspx?id={0}")) %>'>
                                        View questions<span class="quiz-arrow" aria-hidden="true"></span>
                                    </a>
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                    </asp:GridView>
                </div>
                </div>
                <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:QuizDatabase %>" SelectCommand="SELECT * FROM [Quiz]"></asp:SqlDataSource>
            </main>
        </div>
    </form>
</body>
</html>
