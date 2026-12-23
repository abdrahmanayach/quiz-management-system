
<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AddStudent.aspx.cs" Inherits="Project.AddStudent" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>AddStudent</title>
    <style type="text/css">
        .auto-style1 {
            width: 100%;
        }
        .auto-style3 {
            width: 217px;
            font-size: medium;
        }
        .auto-style4 {
            width: 217px;
            height: 24px;
        }
        .auto-style5 {
            height: 24px;
        }
        .auto-style6 {
            direction: ltr;
        }
        .auto-style7 {
            width: 217px;
            font-size: medium;
            height: 26px;
        }
        .auto-style8 {
            height: 26px;
        }
        </style>
</head>
<body>

    <form id="form1" runat="server">

        <h1>
            <strong>Add New Student:</strong></h1>
        <p>
            &nbsp;</p>
        <table class="auto-style1">
            <tr>
                <td class="auto-style3"><strong>Username</strong></td>
                <td>
                    <asp:TextBox ID="stdname" runat="server" MaxLength="24"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td class="auto-style3"><strong>Password</strong></td>
                <td>
                    <asp:TextBox ID="labelPass" runat="server" TextMode="Password" MaxLength="32"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td class="auto-style7"></td>
                <td class="auto-style8">
                    </td>
            </tr>
            <tr>
                <td class="auto-style4">&nbsp;</td>
                <td class="auto-style5">
                    <asp:Button ID="txtUsername" runat="server" Text="Add" Width="101px" OnClick="Button1_Click" />
                &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                    </td>
            </tr>
        </table>
        <h1><strong>List of Student:<asp:GridView ID="GridView1" runat="server" AllowPaging="True" AllowSorting="True" AutoGenerateColumns="False" DataKeyNames="id" DataSourceID="SqlDataSource1" CellPadding="4" ForeColor="#333333" GridLines="None" OnSelectedIndexChanged="GridView1_SelectedIndexChanged" >
            <AlternatingRowStyle BackColor="White" />
            <Columns>
                <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" />
                <asp:BoundField DataField="id" HeaderText="id" InsertVisible="False" ReadOnly="True" SortExpression="id" />
                <asp:BoundField DataField="username" HeaderText="username" SortExpression="username" />
                <asp:TemplateField HeaderText="password">
                    <ItemTemplate>
                        ******
                    </ItemTemplate>
                    <EditItemTemplate>
                        <asp:TextBox ID="txtPassword" runat="server" Text='<%# Bind("password") %>' TextMode="Password" />
                    </EditItemTemplate>
                </asp:TemplateField>
                <asp:CheckBoxField DataField="is_admin" HeaderText="is_admin" SortExpression="is_admin" />
            </Columns>
            <EditRowStyle BackColor="#2461BF" />
            <FooterStyle BackColor="#507CD1" Font-Bold="True" ForeColor="White" />
            <HeaderStyle BackColor="#507CD1" Font-Bold="True" ForeColor="White" />
            <PagerStyle BackColor="#2461BF" ForeColor="White" HorizontalAlign="Center" />
            <RowStyle BackColor="#EFF3FB" />
            <SelectedRowStyle BackColor="#D1DDF1" Font-Bold="True" ForeColor="#333333" />
            <SortedAscendingCellStyle BackColor="#F5F7FB" />
            <SortedAscendingHeaderStyle BackColor="#6D95E1" />
            <SortedDescendingCellStyle BackColor="#E9EBEF" />
            <SortedDescendingHeaderStyle BackColor="#4870BE" />
            </asp:GridView>
            </strong></h1>
        <h1><strong>
            <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:test %>" SelectCommand="SELECT * FROM [users]" ConflictDetection="CompareAllValues" DeleteCommand="DELETE FROM [users] WHERE [id] = @original_id AND [username] = @original_username AND [password] = @original_password AND (([created_at] = @original_created_at) OR ([created_at] IS NULL AND @original_created_at IS NULL)) AND (([updated_at] = @original_updated_at) OR ([updated_at] IS NULL AND @original_updated_at IS NULL)) AND (([is_admin] = @original_is_admin) OR ([is_admin] IS NULL AND @original_is_admin IS NULL))" InsertCommand="INSERT INTO [users] ([username], [password], [created_at], [updated_at], [is_admin]) VALUES (@username, @password, @created_at, @updated_at, @is_admin)" OldValuesParameterFormatString="original_{0}" UpdateCommand="UPDATE [users] SET [username] = @username, [password] = @password, [created_at] = @created_at, [updated_at] = @updated_at, [is_admin] = @is_admin WHERE [id] = @original_id AND [username] = @original_username AND [password] = @original_password AND (([created_at] = @original_created_at) OR ([created_at] IS NULL AND @original_created_at IS NULL)) AND (([updated_at] = @original_updated_at) OR ([updated_at] IS NULL AND @original_updated_at IS NULL)) AND (([is_admin] = @original_is_admin) OR ([is_admin] IS NULL AND @original_is_admin IS NULL))">
                <DeleteParameters>
                    <asp:Parameter Name="original_id" Type="Int32" />
                    <asp:Parameter Name="original_username" Type="String" />
                    <asp:Parameter Name="original_password" Type="String" />
                    <asp:Parameter Name="original_created_at" Type="DateTime" />
                    <asp:Parameter Name="original_updated_at" Type="DateTime" />
                    <asp:Parameter Name="original_is_admin" Type="Boolean" />
                </DeleteParameters>
                <InsertParameters>
                    <asp:Parameter Name="username" Type="String" />
                    <asp:Parameter Name="password" Type="String" />
                    <asp:Parameter Name="created_at" Type="DateTime" />
                    <asp:Parameter Name="updated_at" Type="DateTime" />
                    <asp:Parameter Name="is_admin" Type="Boolean" />
                </InsertParameters>
                <UpdateParameters>
                    <asp:Parameter Name="username" Type="String" />
                    <asp:Parameter Name="password" Type="String" />
                    <asp:Parameter Name="created_at" Type="DateTime" />
                    <asp:Parameter Name="updated_at" Type="DateTime" />
                    <asp:Parameter Name="is_admin" Type="Boolean" />
                    <asp:Parameter Name="original_id" Type="Int32" />
                    <asp:Parameter Name="original_username" Type="String" />
                    <asp:Parameter Name="original_password" Type="String" />
                    <asp:Parameter Name="original_created_at" Type="DateTime" />
                    <asp:Parameter Name="original_updated_at" Type="DateTime" />
                    <asp:Parameter Name="original_is_admin" Type="Boolean" />
                </UpdateParameters>
            </asp:SqlDataSource>
            </strong></h1>
    <p class="auto-style6">
        <asp:GridView ID="GridView2" runat="server">
        </asp:GridView>
        </p>
    </form>
    </body>
</html>
