<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="QuizQuestions.aspx.cs" Inherits="QuizManagementSystem.questions" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <asp:GridView ID="GridView1" runat="server" AllowPaging="True" AllowSorting="True" AutoGenerateColumns="False" DataKeyNames="id" DataSourceID="SqlDataSource1">
                <Columns>
                    <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" />
                    <asp:BoundField DataField="id" HeaderText="id" InsertVisible="False" ReadOnly="True" SortExpression="id" />
                    <asp:BoundField DataField="quiz_id" HeaderText="quiz_id" SortExpression="quiz_id" />
                    <asp:BoundField DataField="question_text" HeaderText="question_text" SortExpression="question_text" />
                    <asp:BoundField DataField="created_at" HeaderText="created_at" SortExpression="created_at" />
                    <asp:BoundField DataField="updated_at" HeaderText="updated_at" SortExpression="updated_at" />
                </Columns>
            </asp:GridView>
            <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConflictDetection="CompareAllValues" ConnectionString="<%$ ConnectionStrings:test %>" DeleteCommand="DELETE FROM [Questions] WHERE [id] = @original_id AND (([quiz_id] = @original_quiz_id) OR ([quiz_id] IS NULL AND @original_quiz_id IS NULL)) AND (([question_text] = @original_question_text) OR ([question_text] IS NULL AND @original_question_text IS NULL)) AND [created_at] = @original_created_at AND [updated_at] = @original_updated_at" InsertCommand="INSERT INTO [Questions] ([quiz_id], [question_text], [created_at], [updated_at]) VALUES (@quiz_id, @question_text, @created_at, @updated_at)" OldValuesParameterFormatString="original_{0}" SelectCommand="SELECT * FROM [Questions] WHERE ([quiz_id] = @quiz_id)" UpdateCommand="UPDATE [Questions] SET [quiz_id] = @quiz_id, [question_text] = @question_text, [created_at] = @created_at, [updated_at] = @updated_at WHERE [id] = @original_id AND (([quiz_id] = @original_quiz_id) OR ([quiz_id] IS NULL AND @original_quiz_id IS NULL)) AND (([question_text] = @original_question_text) OR ([question_text] IS NULL AND @original_question_text IS NULL)) AND [created_at] = @original_created_at AND [updated_at] = @original_updated_at">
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
        </div>
    </form>
</body>
</html>
