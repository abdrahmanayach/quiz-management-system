<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="Project.WebForm1" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .auto-style1 {
            width: 100%;
            height: 79px;
        }
        .auto-style2 {
            width: 148px;
            font-size: large;
            height: 56px;
        }
        .auto-style3 {
            width: 148px;
            font-size: large;
            height: 33px;
        }
        .auto-style4 {
            height: 33px;
        }
        .auto-style6 {
            height: 56px;
        }
        .auto-style7 {
            font-weight: bold;
            font-size: large;
        }
        .auto-style5 {
            margin-top: 1px;
        }
        </style>
</head>
<body>
    <form id="form1" runat="server">
    <h1>Login Form</h1>
        <table class="auto-style1">
            <tr>
                <td class="auto-style3"><strong>Username</strong></td>
                <td class="auto-style4">
                    <asp:TextBox ID="txtUsername" runat="server" Height="19px" Width="382px"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td class="auto-style2"><strong>Password</strong></td>
                <td class="auto-style6">
                    <asp:TextBox ID="txtPass" runat="server" CssClass="auto-style5" Height="23px" Width="379px" TextMode="Password" ></asp:TextBox>
                </td>
            </tr>
        </table>
        <strong>
        <asp:Button ID="Button1" runat="server" CssClass="auto-style7" Text="Login" OnClick="Button1_Click" />
        </strong>
        <h2 ID="labelMsg">
            <strong>
            <asp:Label ID="labelMsg" runat="server" BackColor="White" ForeColor="Red"></asp:Label>
            </strong>
        </h2>
    </form>
    <p>
&nbsp;&nbsp;&nbsp;&nbsp;
    </p>
</body>
</html>
