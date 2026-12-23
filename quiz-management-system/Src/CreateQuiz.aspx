<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="CreateQuiz.aspx.cs" Inherits="QuizManagementSystem.NewTest" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>NewTest</title>
    <style type="text/css">
        .auto-style1 {
            font-size: x-large;
        }
        .auto-style3 {
            width: 100%;
        }
        .auto-style4 {
            width: 177px;
        }
        .auto-style6 {
            width: 177px;
            font-size: x-large;
            height: 72px;
        }
        .auto-style7 {
            width: 587px;
        }
        .auto-style8 {
            width: 177px;
            height: 29px;
        }
        .auto-style10 {
            height: 29px;
        }
        .auto-style11 {
            height: 72px;
        }
        .auto-style12 {
            width: 177px;
            height: 34px;
        }
        .auto-style14 {
            height: 34px;
        }
        .auto-style15 {
            font-weight: normal;
        }
        .auto-style16 {
            width: 177px;
            height: 58px;
        }
        .auto-style17 {
            width: 587px;
            height: 58px;
        }
        .auto-style18 {
            height: 58px;
        }
        .auto-style22 {
            width: 177px;
            height: 39px;
        }
        .auto-style23 {
            width: 587px;
            height: 39px;
        }
        .auto-style24 {
            height: 39px;
        }
        .auto-style25 {
            width: 163px;
        }
        .auto-style27 {
            font-size: large;
        }
        .auto-style28 {
            width: 283px;
            height: 34px;
        }
        .auto-style29 {
            width: 283px;
        }
        .auto-style30 {
            width: 283px;
            height: 29px;
        }
        .auto-style31 {
            width: 177px;
            font-size: x-large;
        }
        .auto-style32 {
            width: 404px;
            height: 34px;
        }
        .auto-style33 {
            width: 404px;
            height: 29px;
        }
        .auto-style34 {
            width: 404px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div id="tab">
            <h1>Add a new test:&nbsp;&nbsp;
                <asp:HyperLink ID="HyperLink1" runat="server" NavigateUrl="~/Src/Dashboard.aspx">Go back</asp:HyperLink>
&nbsp;&nbsp;
                    <asp:Button ID="Button1" runat="server" Text="Submit Test" Width="161px" OnClick="Button1_Click" />
    
            </h1>
            <table class="auto-style3" id="questions-table">
                <tr>
                    <td class="auto-style22"><span class="auto-style1">Quiz</span><strong><span class="auto-style1"> <span class="auto-style15">title</span>:</span></strong>
            </td>
                    <td class="auto-style23" colspan="2">
            <asp:TextBox ID="quizTitle" runat="server"></asp:TextBox>
                    &nbsp;<strong><asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="quizTitle" Display="Dynamic" ErrorMessage="RequiredFieldValidator" ForeColor="Red">Label Cannot be empty</asp:RequiredFieldValidator>
                        </strong></td>
                    <td class="auto-style24">&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style16"><span class="auto-style1">Quiz description:</span></td>
                    <td class="auto-style17" colspan="2">
                        <asp:TextBox ID="quizDesc" runat="server"></asp:TextBox>
                    &nbsp;&nbsp; <strong>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="quizDesc" Display="Dynamic" ErrorMessage="RequiredFieldValidator" ForeColor="Red">Label Cannot be empty</asp:RequiredFieldValidator>
                        </strong>
                    </td>
                    <td class="auto-style18">
                        &nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style31">Time limit(min)</td>
                    <td class="auto-style7" colspan="2">
            <asp:TextBox ID="quizTime" runat="server" OnTextChanged="labelTime_TextChanged1"></asp:TextBox>
&nbsp;&nbsp;&nbsp; <strong>
                        <span class="auto-style27">&nbsp; </span></strong><span class="auto-style27">&nbsp;<strong><asp:RequiredFieldValidator ID="RequiredFieldValidator8" runat="server" ControlToValidate="quizTime" Display="Dynamic" ErrorMessage="RequiredFieldValidator" ForeColor="Red">Label Cannot be empty</asp:RequiredFieldValidator>
                        </strong>
                        </span></td>
                    <td>
                        &nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style6"><strong>Question 1:</strong></td>
                    <td class="auto-style11" colspan="3">
                        <asp:TextBox ID="quest1" runat="server" Width="410px"></asp:TextBox>
                    &nbsp;&nbsp; <strong>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ControlToValidate="quest1" Display="Dynamic" ErrorMessage="RequiredFieldValidator" ForeColor="Red">Label Cannot be empty</asp:RequiredFieldValidator>
                        </strong>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style12">first answer:</td>
                    <td class="auto-style32"><asp:TextBox ID="q1o1" runat="server"></asp:TextBox>
        &nbsp; <strong>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ControlToValidate="q1o1" Display="Dynamic" ErrorMessage="RequiredFieldValidator" ForeColor="Red">Label Cannot be empty</asp:RequiredFieldValidator>
                        </strong></td>
                    <td class="auto-style28" id="correctAnswerList">
                        <asp:RadioButton ID="RadioButton1" runat="server" Text="Correct Choice" GroupName="q1" Checked="True" />
                    </td>
                    <td class="auto-style14"><strong>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="quizDesc" Display="Dynamic" ErrorMessage="please select an option" ForeColor="Red" InitialValue="&quot;&quot;"></asp:RequiredFieldValidator>
                        </strong></td>
                </tr>
                <tr>
                    <td class="auto-style12">second answer:</td>
                    <td class="auto-style32"><asp:TextBox ID="q1o2" runat="server"></asp:TextBox>
        &nbsp;&nbsp; <strong>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server" ControlToValidate="q1o2" Display="Dynamic" ErrorMessage="RequiredFieldValidator" ForeColor="Red">Label Cannot be empty</asp:RequiredFieldValidator>
                        </strong> </td>
                    <td class="auto-style28" id="correctAnswerList">
                        <asp:RadioButton ID="RadioButton2" runat="server" Text="Correct Choice" GroupName="q1" />
                    </td>
                    <td class="auto-style14"></td>
                </tr>
                <tr>
                    <td class="auto-style8">third answer:</td>
                    <td class="auto-style33"><asp:TextBox ID="q1o3" runat="server"></asp:TextBox>
                        <strong>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator7" runat="server" ControlToValidate="q1o3" Display="Dynamic" ErrorMessage="RequiredFieldValidator" ForeColor="Red">Label Cannot be empty</asp:RequiredFieldValidator>
                        </strong>
                    </td>
                    <td class="auto-style30" id="correctAnswerList">
                        <asp:RadioButton ID="RadioButton3" runat="server" Text="Correct Choice" GroupName="q1" />
                    </td>
                    <td class="auto-style10"></td>
                </tr>
                <tr>
                    <td class="auto-style4">&nbsp;</td>
                    <td class="auto-style34">&nbsp;</td>
                    <td class="auto-style29">&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style4">&nbsp;</td>
                    <td class="auto-style34">
                    </td>
                    <td class="auto-style29">&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
            </table>
                    <button  type="button"  onclick="addQuestion()" class="auto-style25">Add new question</button>
                    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <strong><span class="auto-style27">&nbsp; </span></strong><span class="auto-style27">&nbsp;&nbsp; </span>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
    
        </div>
        </form>
</body>

    <script>
        let q = 2;

        function addQuestion() { 
            if (q > 10) return;
            const tbody = document.querySelector('tbody');
            const qt = document.createElement('tr');
            const q1 = document.createElement('tr');
            const q2 = document.createElement('tr');
            const q3 = document.createElement('tr');

            qt.innerHTML = `
              <tr>
                <td class="auto-style6"><b>Question ${q}: </b></td>
                <td class="auto-style11" colspan="3">
                <input name="quest${q}" style="width: 410px;" required/>
              </tr>
            `;

            q1.innerHTML = `
                <tr>
                    <td class="auto-style4">first answer:</td>
                    <td class="auto-style7"><input name="q${q}o1" required/></td>
                    <td class="auto-style7">
                        <input id="RadioButton1" name="q${q}" type="radio" checked  value="RadioButton1"/>
                         Correct Choice
                    </td>
                </tr>
            `;

            q2.innerHTML = `
             <tr>
                <td class="auto-style4">second answer:</td> 
                <td class="auto-style7"><input name="q${q}o2" required/></td>
                <td class="auto-style7">
                <input id="RadioButton2" name="q${q}" type="radio" value="RadioButton2" />
                 Correct Choice
                </td>
             </tr>
            `;

            q3.innerHTML = `
            <tr>
                <td class="auto-style8">third answer:</td>
                <td class="auto-style9"><input name="q${q}o3" required />
                </td>
                <td class="auto-style9">
                <input id="RadioButton3" name="q${q}" type="radio" value="RadioButton3" />
                Correct Choice
                </td>
            </tr>
            `;

            const empty = document.createElement('tr');
            
            empty.innerHTML = `
            <tr>
                <td class="auto-style4">&nbsp;</td>
                <td class="auto-style7">
                </td>
                <td class="auto-style7">&nbsp;</td>
                <td>&nbsp;</td>
            </tr>
            `

            tbody.appendChild(qt);
            tbody.appendChild(q1);
            tbody.appendChild(q2);
            tbody.appendChild(q3);
            tbody.appendChild(empty);
            q++;
        }

        function validateDynamicLabel() {
            var dynamicLabel = document.getElementById("dynamicLabel");
            var dynamicLabelValue = dynamicLabel.innerText.trim();

            if (dynamicLabelValue === "") {
                alert("Dynamic label cannot be empty!");
                return false; // Prevent form submission
            }
            return true; // Proceed with form submission
        }
    </script>

</html>
