<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="StartQuiz.aspx.cs" Inherits="QuizManagementSystem.StartQuiz" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>StartQuiz</title>
    <style type="text/css">
        .auto-style2 {
            font-size: x-large;
        }
    </style>
</head>
<body>
    <form id="quizForm" runat="server">
        <div>
            <h1>
                <strong>
                    <asp:Label ID="quizTitle" runat="server" CssClass="auto-style2" Text="Label"></asp:Label>
                </strong></h1>
        </div>
        <p>
            <asp:Label ID="quizDesc" runat="server" CssClass="auto-style2" Text="Label"></asp:Label>
        </p>
        <p>
            &nbsp;</p>
        <strong>
                <asp:Label ID="timeLabel" runat="server" BorderStyle="None" CssClass="auto-style2" ForeColor="Blue" Text="02:00"></asp:Label>
        <br />
        <br />
                </strong>
        
        <br class="auto-style2" />
        <asp:Repeater ID="Repeater1" runat="server" DataSourceID="SqlDataSource1" OnItemDataBound="Repeater1_ItemDataBound">
    <HeaderTemplate>
    </HeaderTemplate>
    <ItemTemplate>
        <h3><%# Eval("question_text") %></h3>
        <asp:Repeater ID="Repeater2" runat="server">
            <ItemTemplate>
                    <input id='<%# "OptionRadioButton_" + Container.ItemIndex %>'
                           type="radio" 
                           name='<%# "Question_" + Eval("question_id") %>' 
                           value='<%# Eval("option_text") %>' />
                    <%# Eval("option_text") %>
            </ItemTemplate>
        </asp:Repeater>
    </ItemTemplate>
    <FooterTemplate>
    </FooterTemplate>
</asp:Repeater>

<asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:test %>" SelectCommand="SELECT * FROM [Questions] WHERE ([quiz_id] = @quiz_id)">
    <SelectParameters>
        <asp:QueryStringParameter DefaultValue="0" Name="quiz_id" QueryStringField="id" Type="Int32" />
    </SelectParameters>
</asp:SqlDataSource>

        <br />
        <br />
        <br />
            <asp:Button ID="submitQuiz" runat="server" Text="submit" OnClick="submitQuiz_Click" />
        <br />
        <br />
        <br />
        <p>
            &nbsp;</p>
    </form>

     <script>
         let totalTimeInSeconds = <%= timeInSeconds %>
         console.log(totalTimeInSeconds);
        const countdownElement = document.getElementById('timeLabel');
         const submitBtn = document.getElementById('submitQuiz');

        function updateCountdown() {
            const minutes = Math.floor(totalTimeInSeconds / 60);
            const seconds = totalTimeInSeconds % 60;
            countdownElement.textContent = ('0' + minutes).slice(-2) + ':' + ('0' + seconds).slice(-2);

            totalTimeInSeconds--;

            if (totalTimeInSeconds <0) {
                submitBtn.click();
                Debug.WriteLine("test");
                
              
            } else {

                setTimeout(updateCountdown, 1000);
            }
        }

        updateCountdown();
     </script>
</body>
</html>
