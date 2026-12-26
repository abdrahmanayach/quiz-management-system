<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="CreateQuiz.aspx.cs" Inherits="QuizManagementSystem.Pages.Admin.CreateQuiz" %>
<%@ Register Src="~/Controls/AdminNavigation.ascx" TagPrefix="quiz" TagName="AdminNavigation" %>
<%@ Register Src="~/Controls/SignOut.ascx" TagPrefix="quiz" TagName="SignOut" %>
<!doctype html>
<html lang="en">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Create quiz | Quiz Management</title>
    <link runat="server" href="~/Content/bootstrap.min.css" rel="stylesheet" />
    <link runat="server" href="~/Content/Quiz.css" rel="stylesheet" />
</head>
<body class="quiz-ui">
    <form id="form1" runat="server">
        <div class="admin-layout">
            <aside class="admin-rail">
                <quiz:AdminNavigation ID="AdminNav" runat="server" />

            </aside>
            <main class="admin-main" id="main-content" data-validation-scope>
                <div class="admin-page-tools">
                    <a class="back-link quiz-arrow-link" href='<%= ResolveUrl("~/Pages/Admin/AllQuizzes.aspx") %>'><span class="quiz-arrow quiz-arrow--back" aria-hidden="true"></span>All quizzes</a>
                    <quiz:SignOut ID="SignOutControl" runat="server" />
                </div>
                <div class="page-heading page-heading--actions">
                    <div>
                        <h1>Create quiz</h1>
                    </div>
                    <asp:Label ID="QuizError" runat="server" Visible="false" EnableViewState="false" CssClass="field-error" role="alert" Text="Check the time limit and complete each question with three answers. Titles and answers may contain up to 255 characters." />
                    <asp:Button ID="CreateQuizButton" runat="server" Text="Create quiz" OnClick="SaveQuiz" CssClass="quiz-button" data-validate-submit="section" />
                </div>
                <div id="QuizSaveNotice" runat="server" visible="false" enableviewstate="false" class="quiz-save-notice" data-save-notice="true">
                    <div class="quiz-save-notice__message" role="status">
                        <span class="quiz-icon quiz-icon--success" aria-hidden="true"></span>
                        <span>Quiz created</span>
                    </div>
                    <button type="button" class="quiz-save-notice__dismiss" data-dismiss-save-notice aria-label="Dismiss confirmation" hidden><span class="quiz-icon quiz-icon--dismiss" aria-hidden="true"></span></button>
                </div>
                <div class="builder-workspace" data-quiz-builder>
                    <section class="quiz-panel quiz-panel--padded">
                        <h2 class="quiz-panel__title">Quiz details</h2>
                        <div class="quiz-fields">
                            <div class="quiz-field">
                    <asp:Label runat="server" AssociatedControlID="quizTitle" Text="Title" />
                    <asp:TextBox ID="quizTitle" runat="server" CssClass="quiz-input" MaxLength="255" data-validate-field="true" data-required-message="Enter a quiz title." />
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="quizTitle" Display="Dynamic" CssClass="field-error" ErrorMessage="Enter a quiz title." />
                </div>
                            <div class="quiz-field">
                    <asp:Label runat="server" AssociatedControlID="quizDesc" Text="Description" />
                    <asp:TextBox ID="quizDesc" runat="server" CssClass="quiz-input" TextMode="MultiLine" Rows="3" data-validate-field="true" data-validation-format="description" data-required-message="Enter a quiz description." />
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="quizDesc" Display="Dynamic" CssClass="field-error" ErrorMessage="Enter a quiz description." />
                </div>
                            <div class="quiz-field">
                    <asp:Label runat="server" AssociatedControlID="quizTime" Text="Time limit (minutes)" />
                    <asp:TextBox ID="quizTime" runat="server" CssClass="quiz-input" inputmode="numeric" data-validate-field="true" data-validation-format="minutes" data-required-message="Enter a time limit." data-format-message="Enter a positive whole number of minutes." />
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator8" runat="server" ControlToValidate="quizTime" Display="Dynamic" CssClass="field-error" ErrorMessage="Enter a time limit." />
                </div>
                            <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="quizDesc" Display="Dynamic" CssClass="field-error" ErrorMessage="Enter a quiz description." InitialValue="&quot;&quot;" />
                        </div>
                    </section>
                    <section class="quiz-panel quiz-panel--padded">
                        <h2 class="quiz-panel__title">Questions</h2>
                        <div class="builder-questions" data-builder-questions>
                            <div class="builder-question">
                                <h3>Question 1</h3>
                                <div class="quiz-field">
                    <asp:Label runat="server" AssociatedControlID="quest1" Text="Question text" />
                    <asp:TextBox ID="quest1" runat="server" CssClass="quiz-input" placeholder="Enter your question" data-validate-field="true" data-required-message="Enter a question." />
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ControlToValidate="quest1" Display="Dynamic" CssClass="field-error" ErrorMessage="Enter a question." />
                </div>
                                <div class="builder-option builder-option__headings"><span>Answer options</span><span>Correct answer</span></div>
                                <div class="builder-option">
                                    <asp:Label runat="server" AssociatedControlID="q1o1" Text="Answer 1" CssClass="visually-hidden" />
                                    <asp:TextBox ID="q1o1" runat="server" CssClass="quiz-input" placeholder="Answer 1" MaxLength="255" data-validate-field="true" data-required-message="Enter answer 1." />
                                    <asp:RadioButton ID="RadioButton1" runat="server" Text="Answer 1 is correct" GroupName="q1" CssClass="builder-choice" Checked="true" />
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ControlToValidate="q1o1" Display="Dynamic" CssClass="field-error" ErrorMessage="Enter answer 1." />
                                </div>
                                <div class="builder-option">
                                    <asp:Label runat="server" AssociatedControlID="q1o2" Text="Answer 2" CssClass="visually-hidden" />
                                    <asp:TextBox ID="q1o2" runat="server" CssClass="quiz-input" placeholder="Answer 2" MaxLength="255" data-validate-field="true" data-required-message="Enter answer 2." />
                                    <asp:RadioButton ID="RadioButton2" runat="server" Text="Answer 2 is correct" GroupName="q1" CssClass="builder-choice" />
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server" ControlToValidate="q1o2" Display="Dynamic" CssClass="field-error" ErrorMessage="Enter answer 2." />
                                </div>
                                <div class="builder-option">
                                    <asp:Label runat="server" AssociatedControlID="q1o3" Text="Answer 3" CssClass="visually-hidden" />
                                    <asp:TextBox ID="q1o3" runat="server" CssClass="quiz-input" placeholder="Answer 3" MaxLength="255" data-validate-field="true" data-required-message="Enter answer 3." />
                                    <asp:RadioButton ID="RadioButton3" runat="server" Text="Answer 3 is correct" GroupName="q1" CssClass="builder-choice" />
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator7" runat="server" ControlToValidate="q1o3" Display="Dynamic" CssClass="field-error" ErrorMessage="Enter answer 3." />
                                </div>
                            </div>
                        </div>
                        <div class="builder-footer">
                            <button type="button" class="quiz-button quiz-button--quiet quiz-button--with-icon" data-add-question hidden>
                                <span class="quiz-icon quiz-icon--add" aria-hidden="true"></span>
                                <span>Add question</span>
                            </button>
                            <span class="muted" data-question-count aria-live="polite">1 of 10 questions</span>
                        </div>
                        <template data-question-template>
                            <div class="builder-question">
                                <h3></h3>
                                <div class="quiz-field">
                                    <label>Question text</label>
                                    <input type="text" class="quiz-input" placeholder="Enter your question" required data-question-text data-validate-field data-required-message="Enter a question." />
                                </div>
                                <div class="builder-option builder-option__headings"><span>Answer options</span><span>Correct answer</span></div>
                                <div class="builder-option">
                                    <label class="visually-hidden">Answer 1</label>
                                    <input type="text" class="quiz-input" placeholder="Answer 1" maxlength="255" required data-answer-text data-validate-field data-required-message="Enter answer 1." />
                                    <input class="builder-option__correct" aria-label="Answer 1 is correct" type="radio" value="RadioButton1" checked data-correct-choice />
                                </div>
                                <div class="builder-option">
                                    <label class="visually-hidden">Answer 2</label>
                                    <input type="text" class="quiz-input" placeholder="Answer 2" maxlength="255" required data-answer-text data-validate-field data-required-message="Enter answer 2." />
                                    <input class="builder-option__correct" aria-label="Answer 2 is correct" type="radio" value="RadioButton2" data-correct-choice />
                                </div>
                                <div class="builder-option">
                                    <label class="visually-hidden">Answer 3</label>
                                    <input type="text" class="quiz-input" placeholder="Answer 3" maxlength="255" required data-answer-text data-validate-field data-required-message="Enter answer 3." />
                                    <input class="builder-option__correct" aria-label="Answer 3 is correct" type="radio" value="RadioButton3" data-correct-choice />
                                </div>
                            </div>
                        </template>
                    </section>
                </div>
            </main>
        </div>
    </form>
    <script src='<%= ResolveUrl("~/Scripts/quiz-ui.js") %>' defer></script>
</body>
</html>
