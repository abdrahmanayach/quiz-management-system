<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Home.aspx.cs" Inherits="QuizManagementSystem.Pages.Student.Home" %>
<%@ Register Src="~/Controls/QuizPagination.ascx" TagPrefix="quiz" TagName="Pagination" %>
<%@ Register Src="~/Controls/SignOut.ascx" TagPrefix="quiz" TagName="SignOut" %>
<!doctype html>
<html lang="en">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Available quizzes | Quiz Management</title>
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
        <main class="student-main" id="main-content">
            <div class="student-heading">
                <h1>Available quizzes</h1>
                <p class="lede">Choose a quiz when you&rsquo;re ready to begin.</p>
            </div>
            <asp:GridView ID="GridView1" runat="server" CssClass="quiz-catalog-grid" AutoGenerateColumns="False" DataKeyNames="id" DataSourceID="SqlDataSource2" AllowPaging="True" AllowSorting="True" GridLines="None">
                <HeaderStyle CssClass="quiz-catalog__sort" />
                <PagerStyle CssClass="quiz-table__pager" />
                <PagerTemplate><quiz:Pagination ID="Pager" runat="server" /></PagerTemplate>
                <EmptyDataRowStyle CssClass="quiz-table__empty" />
                <EmptyDataTemplate><div class="quiz-panel quiz-panel--padded">No quizzes are available yet.</div></EmptyDataTemplate>
                <Columns>
                    <asp:TemplateField>
                        <HeaderTemplate>
                            <div class="quiz-sort" role="group" aria-labelledby="quiz-sort-label">
                                <span class="quiz-sort__label" id="quiz-sort-label">
                                    <span class="quiz-icon quiz-icon--sort" aria-hidden="true"></span>Sort by
                                </span>
                                <div class="quiz-sort__choices">
                                    <span class="quiz-sort__choice" data-sort-direction='<%# CurrentSortDirection("title") %>'>
                                        <asp:Button ID="SortByTitle" runat="server" CommandName="Sort" CommandArgument="title" Text="Title" CausesValidation="false" UseSubmitBehavior="false" CssClass="quiz-sort__button"
                                            aria-pressed='<%# GridView1.SortExpression == "title" ? "true" : "false" %>' aria-describedby='<%# GridView1.SortExpression == "title" ? "quiz-sort-direction" : null %>' />
                                        <span class="quiz-icon quiz-sort__direction" aria-hidden="true"></span>
                                    </span>
                                    <span class="quiz-sort__choice" data-sort-direction='<%# CurrentSortDirection("description") %>'>
                                        <asp:Button ID="SortByDescription" runat="server" CommandName="Sort" CommandArgument="description" Text="Description" CausesValidation="false" UseSubmitBehavior="false" CssClass="quiz-sort__button"
                                            aria-pressed='<%# GridView1.SortExpression == "description" ? "true" : "false" %>' aria-describedby='<%# GridView1.SortExpression == "description" ? "quiz-sort-direction" : null %>' />
                                        <span class="quiz-icon quiz-sort__direction" aria-hidden="true"></span>
                                    </span>
                                    <span class="quiz-sort__choice" data-sort-direction='<%# CurrentSortDirection("id") %>'>
                                        <asp:Button ID="SortById" runat="server" CommandName="Sort" CommandArgument="id" Text="Quiz ID" CausesValidation="false" UseSubmitBehavior="false" CssClass="quiz-sort__button"
                                            aria-pressed='<%# GridView1.SortExpression == "id" ? "true" : "false" %>' aria-describedby='<%# GridView1.SortExpression == "id" ? "quiz-sort-direction" : null %>' />
                                        <span class="quiz-icon quiz-sort__direction" aria-hidden="true"></span>
                                    </span>
                                </div>
                                <span class="visually-hidden" id="quiz-sort-direction"><%# CurrentSortDirection(GridView1.SortExpression) %></span>
                            </div>
                        </HeaderTemplate>
                        <ItemTemplate>
                            <article class="quiz-panel quiz-panel--padded quiz-catalog__item">
                                <span class="quiz-glyph" aria-hidden="true"><span class="quiz-icon quiz-icon--quizzes"></span></span>
                                <h2><%#: Eval("title") %></h2>
                                <p class="quiz-catalog__description"><%#: Eval("description") %></p>
                                <div class="quiz-catalog__foot">
                                    <span class="quiz-catalog__time"><%#: Eval("time") %> min</span>
                                    <asp:HyperLink runat="server" CssClass="quiz-button" Text="Start quiz" NavigateUrl='<%# Eval("id", "~/Pages/Student/StartQuiz.aspx?id={0}") %>' />
                                </div>
                            </article>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
            <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:QuizDatabase %>" SelectCommand="SELECT * FROM [Quiz]"></asp:SqlDataSource>
        </main>
    </form>
</body>
</html>
