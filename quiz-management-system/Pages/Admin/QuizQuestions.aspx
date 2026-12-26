<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="QuizQuestions.aspx.cs" Inherits="QuizManagementSystem.Pages.Admin.QuizQuestions" %>
<%@ Register Src="~/Controls/AdminNavigation.ascx" TagPrefix="quiz" TagName="AdminNavigation" %>
<%@ Register Src="~/Controls/SignOut.ascx" TagPrefix="quiz" TagName="SignOut" %>
<%@ Register Src="~/Controls/QuizPagination.ascx" TagPrefix="quiz" TagName="Pagination" %>
<%@ Register Src="~/Controls/DeleteConfirmation.ascx" TagPrefix="quiz" TagName="DeleteConfirmation" %>
<!doctype html>
<html lang="en">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Quiz questions | Quiz Management</title>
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
                    <a class="back-link quiz-arrow-link" href='<%= ResolveUrl("~/Pages/Admin/AllQuizzes.aspx") %>'><span class="quiz-arrow quiz-arrow--back" aria-hidden="true"></span>All quizzes</a>
                    <quiz:SignOut ID="SignOutControl" runat="server" />
                </div>
                <div class="page-heading">
                    <div>
                        <h1>Quiz questions</h1>
                    </div>
                </div>
                <asp:Label ID="QuestionFeedback" runat="server" Visible="false" CssClass="grid-feedback field-error" role="alert" data-grid-feedback="true" />
                <div id="QuestionSaveNotice" runat="server" visible="false" enableviewstate="false" class="quiz-save-notice" data-save-notice="true">
                    <div class="quiz-save-notice__message" role="status">
                        <span class="quiz-icon quiz-icon--success" aria-hidden="true"></span>
                        <span>Question updated</span>
                    </div>
                    <button type="button" class="quiz-save-notice__dismiss" data-dismiss-save-notice aria-label="Dismiss confirmation" hidden><span class="quiz-icon quiz-icon--dismiss" aria-hidden="true"></span></button>
                </div>
                <div class="quiz-panel">
                    <div class="quiz-table-wrap">
                    <asp:GridView ID="GridView1" runat="server" CssClass="quiz-table" GridLines="None" UseAccessibleHeader="True" AutoGenerateColumns="False" DataSourceID="SqlDataSource1" AllowPaging="True" AllowSorting="True" DataKeyNames="id">
                        <PagerStyle CssClass="quiz-table__pager" />
                        <EditRowStyle CssClass="quiz-table__edit-row" />
                        <PagerTemplate><quiz:Pagination ID="Pager" runat="server" /></PagerTemplate>
                        <EmptyDataRowStyle CssClass="quiz-table__empty" />
                        <EmptyDataTemplate>There are no questions for this quiz.</EmptyDataTemplate>
                        <Columns>
                            <asp:BoundField DataField="id" HeaderText="ID" InsertVisible="False" ReadOnly="True" SortExpression="id" />
                            <asp:TemplateField HeaderText="Quiz ID" SortExpression="quiz_id">
                                <ItemTemplate><asp:Literal ID="quizIdValue" runat="server" Mode="Encode" Text='<%# Bind("quiz_id") %>' /></ItemTemplate>
                                <EditItemTemplate>
                                    <asp:TextBox ID="editQuizId" runat="server" Text='<%# Bind("quiz_id") %>' CssClass="quiz-input" inputmode="numeric" aria-label="Quiz ID" data-validate-field="true" data-validation-format="integer" data-format-message="Enter a whole-number quiz ID." />
                                </EditItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Question" SortExpression="question_text">
                                <ItemStyle CssClass="delete-item-name" />
                                <ItemTemplate><asp:Literal ID="questionValue" runat="server" Mode="Encode" Text='<%# Bind("question_text") %>' /></ItemTemplate>
                                <EditItemTemplate>
                                    <asp:TextBox ID="editQuestion" runat="server" Text='<%# Bind("question_text") %>' CssClass="quiz-input" aria-label="Question" data-validate-field="true" data-required-message="Enter the question text." />
                                </EditItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Created" SortExpression="created_at">
                                <ItemTemplate>
                                    <asp:Literal ID="createdAtValue" runat="server" Visible="false" Text='<%# Bind("created_at", "{0:yyyy-MM-ddTHH:mm:ss.fff}") %>' />
                                    <%#: Eval("created_at", "{0:d}") %>
                                </ItemTemplate>
                                <EditItemTemplate>
                                    <div class="quiz-date-field">
                                        <asp:TextBox ID="editCreatedAt" runat="server" Text='<%# Bind("created_at", "{0:yyyy-MM-ddTHH:mm:ss.fff}") %>' TextMode="DateTimeLocal" CssClass="quiz-input" step="0.001" min="1753-01-01T00:00" max="9999-12-31T23:59:59.997" aria-label="Created date and time" data-validate-field="true" data-required-message="Enter the created date and time." data-format-message="Enter a valid date and time." data-quiz-date-field="true" />
                                        <button type="button" class="quiz-input quiz-date-trigger" data-quiz-date-trigger aria-haspopup="dialog" aria-controls="question-date-calendar" aria-expanded="false" hidden>
                                            <span data-quiz-date-label>Choose date and time</span>
                                            <span class="quiz-icon quiz-icon--calendar" aria-hidden="true"></span>
                                        </button>
                                    </div>
                                </EditItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Updated" SortExpression="updated_at">
                                <ItemTemplate>
                                    <asp:Literal ID="updatedAtValue" runat="server" Visible="false" Text='<%# Bind("updated_at", "{0:yyyy-MM-ddTHH:mm:ss.fff}") %>' />
                                    <%#: Eval("updated_at", "{0:d}") %>
                                </ItemTemplate>
                                <EditItemTemplate>
                                    <div class="quiz-date-field">
                                        <asp:TextBox ID="editUpdatedAt" runat="server" Text='<%# Bind("updated_at", "{0:yyyy-MM-ddTHH:mm:ss.fff}") %>' TextMode="DateTimeLocal" CssClass="quiz-input" step="0.001" min="1753-01-01T00:00" max="9999-12-31T23:59:59.997" aria-label="Updated date and time" data-validate-field="true" data-required-message="Enter the updated date and time." data-format-message="Enter a valid date and time." data-quiz-date-field="true" />
                                        <button type="button" class="quiz-input quiz-date-trigger" data-quiz-date-trigger aria-haspopup="dialog" aria-controls="question-date-calendar" aria-expanded="false" hidden>
                                            <span data-quiz-date-label>Choose date and time</span>
                                            <span class="quiz-icon quiz-icon--calendar" aria-hidden="true"></span>
                                        </button>
                                    </div>
                                </EditItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Actions">
                                <ItemStyle CssClass="quiz-table__actions" />
                                <ItemTemplate>
                                    <asp:LinkButton runat="server" CommandName="Edit" CausesValidation="false" Text="Edit" />
                                    <asp:LinkButton runat="server" CommandName="Delete" CausesValidation="false" Text="Delete" data-delete="true" data-delete-kind="question"
                                        OnClientClick="if (!this.hasAttribute('data-delete-dialog-ready') &amp;&amp; !confirm('Delete this question?')) return false;" />
                                </ItemTemplate>
                                <EditItemTemplate>
                                    <div class="quiz-table__edit-actions">
                                        <asp:LinkButton runat="server" CommandName="Update" Text="Save" CssClass="quiz-button" data-validate-submit="row" />
                                        <asp:LinkButton runat="server" CommandName="Cancel" Text="Cancel" CssClass="quiz-button quiz-button--quiet" CausesValidation="false" />
                                    </div>
                                </EditItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                    </asp:GridView>
                </div>
                </div>
                <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConflictDetection="CompareAllValues" ConnectionString="<%$ ConnectionStrings:QuizDatabase %>" OnDeleted="QuestionChangeCompleted" OnUpdated="QuestionUpdated" DeleteCommand="DELETE FROM [Questions] WHERE [id] = @original_id AND (([quiz_id] = @original_quiz_id) OR ([quiz_id] IS NULL AND @original_quiz_id IS NULL)) AND ((CONVERT(nvarchar(max), [question_text]) = @original_question_text) OR ([question_text] IS NULL AND @original_question_text IS NULL)) AND [created_at] = @original_created_at AND [updated_at] = @original_updated_at" InsertCommand="INSERT INTO [Questions] ([quiz_id], [question_text], [created_at], [updated_at]) VALUES (@quiz_id, @question_text, @created_at, @updated_at)" OldValuesParameterFormatString="original_{0}" SelectCommand="SELECT * FROM [Questions] WHERE ([quiz_id] = @quiz_id)" UpdateCommand="UPDATE [Questions] SET [quiz_id] = @quiz_id, [question_text] = @question_text, [created_at] = @created_at, [updated_at] = @updated_at WHERE [id] = @original_id AND (([quiz_id] = @original_quiz_id) OR ([quiz_id] IS NULL AND @original_quiz_id IS NULL)) AND ((CONVERT(nvarchar(max), [question_text]) = @original_question_text) OR ([question_text] IS NULL AND @original_question_text IS NULL)) AND [created_at] = @original_created_at AND [updated_at] = @original_updated_at">
                <DeleteParameters>
                    <asp:Parameter Name="original_id" Type="Int32" />
                    <asp:Parameter Name="original_quiz_id" Type="Int32" />
                    <asp:Parameter Name="original_question_text" Type="String" />
                    <asp:Parameter Name="original_created_at" Type="DateTime" />
                    <asp:Parameter Name="original_updated_at" Type="DateTime" />
                </DeleteParameters>
                <InsertParameters>
                    <asp:Parameter Name="quiz_id" Type="Int32" />
                    <asp:Parameter Name="question_text" Type="String" />
                    <asp:Parameter Name="created_at" Type="DateTime" />
                    <asp:Parameter Name="updated_at" Type="DateTime" />
                </InsertParameters>
                <SelectParameters>
                    <asp:QueryStringParameter DefaultValue="1" Name="quiz_id" QueryStringField="id" Type="Int32" />
                </SelectParameters>
                <UpdateParameters>
                    <asp:Parameter Name="quiz_id" Type="Int32" />
                    <asp:Parameter Name="question_text" Type="String" />
                    <asp:Parameter Name="created_at" Type="DateTime" />
                    <asp:Parameter Name="updated_at" Type="DateTime" />
                    <asp:Parameter Name="original_id" Type="Int32" />
                    <asp:Parameter Name="original_quiz_id" Type="Int32" />
                    <asp:Parameter Name="original_question_text" Type="String" />
                    <asp:Parameter Name="original_created_at" Type="DateTime" />
                    <asp:Parameter Name="original_updated_at" Type="DateTime" />
                </UpdateParameters>
            </asp:SqlDataSource>
            </main>
        </div>
        <quiz:DeleteConfirmation ID="DeleteConfirmation" runat="server" />
        <dialog id="question-date-calendar" class="quiz-dialog quiz-calendar" data-quiz-calendar aria-labelledby="quiz-calendar-title">
            <h2 id="quiz-calendar-title" data-calendar-title>Date and time</h2>
            <div class="quiz-calendar__navigation">
                <button type="button" class="quiz-button quiz-button--quiet quiz-calendar__step" data-calendar-previous aria-label="Previous month"><span class="quiz-arrow quiz-arrow--back" aria-hidden="true"></span></button>
                <select class="quiz-input" data-calendar-month aria-label="Month"></select>
                <input class="quiz-input" data-calendar-year type="number" inputmode="numeric" min="1753" max="9999" aria-label="Year" />
                <button type="button" class="quiz-button quiz-button--quiet quiz-calendar__step" data-calendar-next aria-label="Next month"><span class="quiz-arrow" aria-hidden="true"></span></button>
            </div>
            <div class="quiz-calendar__week" aria-hidden="true">
                <span>Su</span><span>Mo</span><span>Tu</span><span>We</span><span>Th</span><span>Fr</span><span>Sa</span>
            </div>
            <div class="quiz-calendar__days" data-calendar-days role="group" aria-label="Days of the month"></div>
            <div class="quiz-field quiz-calendar__time">
                <label for="quiz-calendar-time">Time</label>
                <input id="quiz-calendar-time" class="quiz-input" type="text" data-calendar-time autocomplete="off" spellcheck="false" placeholder="HH:MM:SS.mmm" aria-describedby="quiz-calendar-time-hint quiz-calendar-time-error" />
                <span class="muted quiz-calendar__hint" id="quiz-calendar-time-hint">24-hour time. Seconds and milliseconds are optional.</span>
                <span class="field-error" id="quiz-calendar-time-error" data-calendar-error role="alert" hidden></span>
            </div>
            <div class="quiz-dialog__actions">
                <button type="button" class="quiz-button quiz-button--quiet" data-calendar-cancel>Cancel</button>
                <button type="button" class="quiz-button" data-calendar-apply>Apply</button>
            </div>
        </dialog>
    </form>
    <script src='<%= ResolveUrl("~/Scripts/quiz-ui.js") %>' defer></script>
    <script src='<%= ResolveUrl("~/Scripts/quiz-calendar.js") %>' defer></script>
</body>
</html>
