<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AddStudent.aspx.cs" Inherits="QuizManagementSystem.Pages.Admin.AddStudent" %>
<%@ Register Src="~/Controls/AdminNavigation.ascx" TagPrefix="quiz" TagName="AdminNavigation" %>
<%@ Register Src="~/Controls/SignOut.ascx" TagPrefix="quiz" TagName="SignOut" %>
<%@ Register Src="~/Controls/QuizPagination.ascx" TagPrefix="quiz" TagName="Pagination" %>
<%@ Register Src="~/Controls/DeleteConfirmation.ascx" TagPrefix="quiz" TagName="DeleteConfirmation" %>
<!doctype html>
<html lang="en">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Students | Quiz Management</title>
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
                        <h1>Students</h1>
                        <p class="lede">Add students and manage their accounts.</p>
                    </div>
                </div>
                <asp:Label ID="AccountFeedback" runat="server" Visible="false" CssClass="grid-feedback field-error" role="alert" data-grid-feedback="true" />
                <div id="StudentSaveNotice" runat="server" visible="false" enableviewstate="false" class="quiz-save-notice" data-save-notice="true">
                    <div class="quiz-save-notice__message" role="status">
                        <span class="quiz-icon quiz-icon--success" aria-hidden="true"></span>
                        <span><asp:Literal ID="StudentSaveMessage" runat="server" Mode="Encode" /></span>
                    </div>
                    <button type="button" class="quiz-save-notice__dismiss" data-dismiss-save-notice aria-label="Dismiss confirmation" hidden><span class="quiz-icon quiz-icon--dismiss" aria-hidden="true"></span></button>
                </div>
                <div class="student-workspace">
                    <section class="quiz-panel quiz-panel--padded">
                        <h2 class="quiz-panel__title">Student list</h2>
                        <div class="quiz-table-wrap">
                    <asp:GridView ID="GridView1" runat="server" CssClass="quiz-table" GridLines="None" UseAccessibleHeader="True" AutoGenerateColumns="False" DataSourceID="SqlDataSource1" AllowPaging="True" AllowSorting="True" DataKeyNames="id">
                        <PagerStyle CssClass="quiz-table__pager" />
                        <EditRowStyle CssClass="quiz-table__edit-row" />
                        <PagerTemplate><quiz:Pagination ID="Pager" runat="server" /></PagerTemplate>
                        <EmptyDataRowStyle CssClass="quiz-table__empty" />
                        <EmptyDataTemplate>No student accounts to display.</EmptyDataTemplate>
                        <Columns>
                            <asp:BoundField DataField="id" HeaderText="ID" InsertVisible="False" ReadOnly="True" SortExpression="id" />
                            <asp:TemplateField HeaderText="Username" SortExpression="username">
                                <ItemStyle CssClass="student-username delete-item-name" />
                                <ItemTemplate><asp:Literal ID="usernameValue" runat="server" Mode="Encode" Text='<%# Bind("username") %>' /></ItemTemplate>
                                <EditItemTemplate>
                                    <asp:TextBox ID="editUsername" runat="server" Text='<%# Bind("username") %>' CssClass="quiz-input" MaxLength="255" aria-label="Username" data-validate-field="true" data-required-message="Enter a username." />
                                </EditItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Password">
                                <ItemTemplate>
                                    <asp:Literal ID="createdAtValue" runat="server" Visible="false" Text='<%# Bind("created_at", "{0:yyyy-MM-ddTHH:mm:ss.fff}") %>' />
                                    <asp:Literal ID="updatedAtValue" runat="server" Visible="false" Text='<%# Bind("updated_at", "{0:yyyy-MM-ddTHH:mm:ss.fff}") %>' />
                                    <span aria-hidden="true">&bull;&bull;&bull;&bull;&bull;&bull;</span><span class="visually-hidden">Password masked</span>
                                </ItemTemplate>
                                <EditItemTemplate>
                                    <asp:Literal ID="createdAtEditValue" runat="server" Visible="false" Text='<%# Bind("created_at", "{0:yyyy-MM-ddTHH:mm:ss.fff}") %>' />
                                    <asp:Literal ID="updatedAtEditValue" runat="server" Visible="false" Text='<%# Bind("updated_at", "{0:yyyy-MM-ddTHH:mm:ss.fff}") %>' />
                                    <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="quiz-input" MaxLength="255" autocomplete="new-password" aria-label="New password, leave blank to keep current password" placeholder="Leave blank to keep" />
                                </EditItemTemplate>
                            </asp:TemplateField>
                            <asp:CheckBoxField DataField="is_admin" HeaderText="Admin" SortExpression="is_admin">
                                <ItemStyle CssClass="student-role" />
                            </asp:CheckBoxField>
                            <asp:TemplateField HeaderText="Actions">
                                <ItemStyle CssClass="quiz-table__actions" />
                                <ItemTemplate>
                                    <asp:LinkButton runat="server" CommandName="Edit" CausesValidation="false" Text="Edit" />
                                    <asp:LinkButton runat="server" CommandName="Delete" CausesValidation="false" Text="Delete" data-delete="true" data-delete-kind="account"
                                        OnClientClick="if (!this.hasAttribute('data-delete-dialog-ready') &amp;&amp; !confirm('Delete this account?')) return false;" />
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
                    </section>
                    <section class="quiz-panel quiz-panel--padded student-workspace__form" data-validation-scope>
                        <h2 class="quiz-panel__title">Add student</h2>
                        <div class="quiz-fields">
                            <div class="quiz-field">
                    <asp:Label runat="server" AssociatedControlID="StudentName" Text="Username" />
                    <asp:TextBox ID="StudentName" runat="server" CssClass="quiz-input" MaxLength="24" autocomplete="off" autocapitalize="none" spellcheck="false" data-validate-field="true" data-required-message="Enter a username." />
                </div>
                            <div class="quiz-field">
                    <asp:Label runat="server" AssociatedControlID="StudentPassword" Text="Password" />
                    <div class="password-field">
                        <asp:TextBox ID="StudentPassword" runat="server" TextMode="Password" CssClass="quiz-input" MaxLength="255" autocomplete="new-password" data-validate-field="true" data-required-message="Enter a password." />
                        <button type="button" class="password-toggle" aria-label="Show password" data-password-toggle hidden>
                            <span class="password-toggle__icon" aria-hidden="true"></span><span data-password-action>Show</span>
                        </button>
                    </div>
                </div>
                            <asp:Button ID="AddStudentButton" runat="server" Text="Add student" OnClick="SaveStudent" CssClass="quiz-button" CausesValidation="false" data-validate-submit="section" />
                        </div>
                    </section>
                </div>
                <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:QuizDatabase %>" SelectCommand="SELECT id, username, created_at, updated_at, is_admin FROM dbo.users" ConflictDetection="CompareAllValues" OnDeleted="AccountChangeCompleted" OnUpdated="AccountUpdated" OnUpdating="PrepareAccountUpdate" DeleteCommand="DELETE FROM [users] WHERE [id] = @original_id AND [username] = @original_username AND (([created_at] = @original_created_at) OR ([created_at] IS NULL AND @original_created_at IS NULL)) AND (([updated_at] = @original_updated_at) OR ([updated_at] IS NULL AND @original_updated_at IS NULL)) AND (([is_admin] = @original_is_admin) OR ([is_admin] IS NULL AND @original_is_admin IS NULL))" OldValuesParameterFormatString="original_{0}" UpdateCommand="UPDATE [users] SET [username] = @username, password_hash = COALESCE(@password_hash, password_hash), [created_at] = @created_at, [updated_at] = @updated_at, [is_admin] = @is_admin WHERE [id] = @original_id AND [username] = @original_username AND (([created_at] = @original_created_at) OR ([created_at] IS NULL AND @original_created_at IS NULL)) AND (([updated_at] = @original_updated_at) OR ([updated_at] IS NULL AND @original_updated_at IS NULL)) AND (([is_admin] = @original_is_admin) OR ([is_admin] IS NULL AND @original_is_admin IS NULL))">
                <DeleteParameters>
                    <asp:Parameter Name="original_id" Type="Int32" />
                    <asp:Parameter Name="original_username" Type="String" />
                    <asp:Parameter Name="original_created_at" Type="DateTime" />
                    <asp:Parameter Name="original_updated_at" Type="DateTime" />
                    <asp:Parameter Name="original_is_admin" Type="Boolean" />
                </DeleteParameters>
                <UpdateParameters>
                    <asp:Parameter Name="username" Type="String" />
                    <asp:Parameter Name="password_hash" Type="String" />
                    <asp:Parameter Name="created_at" Type="DateTime" />
                    <asp:Parameter Name="updated_at" Type="DateTime" />
                    <asp:Parameter Name="is_admin" Type="Boolean" />
                    <asp:Parameter Name="original_id" Type="Int32" />
                    <asp:Parameter Name="original_username" Type="String" />
                    <asp:Parameter Name="original_created_at" Type="DateTime" />
                    <asp:Parameter Name="original_updated_at" Type="DateTime" />
                    <asp:Parameter Name="original_is_admin" Type="Boolean" />
                </UpdateParameters>
            </asp:SqlDataSource>
            </main>
        </div>
        <quiz:DeleteConfirmation ID="DeleteConfirmation" runat="server" />
    </form>
    <script src='<%= ResolveUrl("~/Scripts/quiz-ui.js") %>' defer></script>
</body>
</html>
