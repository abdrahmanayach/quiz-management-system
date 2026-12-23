<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="Project.MainPage" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .auto-style1 {
            font-size: x-large;
        }
        .auto-style2 {
            width: 100%;
        }
        .auto-style3 {
            width: 396px;
        }
        .auto-style4 {
            font-weight: bold;
            margin-right: 49px;
        }
        .auto-style6 {
            height: 24px;
        }
        .auto-style5 {
            font-weight: bold;
            margin-left: 0px;
            margin-bottom: 6px;
        }
        .auto-style7 {
            font-weight: bold;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <p class="auto-style1">
            <strong>DashBoard:</strong></p>
        <p class="auto-style1">
            &nbsp;</p>
        <table class="auto-style2">
            <tr>
                <td class="auto-style3">
                    <strong>
            <asp:Button ID="bntAddStudent" runat="server" PostBackUrl="~/Src/AddStudent.aspx" Text="Add Student" OnClick="bntAddStudent_Click" CssClass="auto-style7" Height="51px" Width="247px" />
                    </strong>
                </td>
                <td>
                    <strong>
        <asp:Button ID="btnNewQuiz" runat="server" PostBackUrl="~/Src/CreateQuiz.aspx" Text="Add new quiz" OnClick="btnNewTest_Click" CssClass="auto-style7" Height="48px" Width="270px" />
                    </strong>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                </td>
            </tr>
            <tr>
                <td class="auto-style3">
                    <strong>
        <asp:Button ID="btnViewStudent" runat="server" PostBackUrl="~/Src/AddStudent.aspx" Text="View students" CssClass="auto-style4" Height="47px" Width="245px" />
                    </strong>
                </td>
                <td>
                    <strong>
                    <asp:Button ID="Button1" runat="server" PostBackUrl="~/Src/Results.aspx" Text="View Results" CssClass="auto-style7" Height="47px" Width="273px" />
                    </strong>
                </td>
            </tr>
            <tr>
                <td class="auto-style6" colspan="2">
                    &nbsp;<strong><asp:Button ID="Button2" runat="server" OnClick="Button2_Click" Text="Logout" CssClass="auto-style5" Height="52px" Width="244px" />
                    </strong>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;
                </td>
            </tr>
        </table>
        <p>
            &nbsp;</p>
        <br />
        <br />
        <br />
        <br />
        <br />
        <br />
    </form>
</body>
</html>
