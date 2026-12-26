<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="QuizManagementSystem.Pages.Account.Login" %>
<!doctype html>
<html lang="en">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Sign in | Quiz Management</title>
    <link runat="server" href="~/Content/bootstrap.min.css" rel="stylesheet" />
    <link runat="server" href="~/Content/Quiz.css" rel="stylesheet" />
</head>
<body class="quiz-ui quiz-login">
    <form id="form1" runat="server">
        <main class="login-layout">
            <section class="login-main" aria-labelledby="login-heading">
                <div class="quiz-brand"><span class="brand-mark" aria-hidden="true"></span> Quiz Management</div>
                <div class="login-form" data-validation-scope>
                    <div>
                        <h1 id="login-heading">Sign in</h1>
                        <p class="lede">Enter your username and password.</p>
                    </div>
                    <div class="quiz-fields">
                        <div class="quiz-field">
            <asp:Label runat="server" AssociatedControlID="txtUsername" Text="Username" />
            <asp:TextBox ID="txtUsername" runat="server" CssClass="quiz-input" autocomplete="username" autocapitalize="none" spellcheck="false" data-validate-field="true" data-required-message="Enter your username." />
        </div>
                        <div class="quiz-field">
            <asp:Label runat="server" AssociatedControlID="txtPass" Text="Password" />
            <div class="password-field">
                <asp:TextBox ID="txtPass" runat="server" TextMode="Password" CssClass="quiz-input" autocomplete="current-password" data-validate-field="true" data-required-message="Enter your password." />
                    <button type="button" class="password-toggle" aria-label="Show password" data-password-toggle hidden>
                        <span class="password-toggle__icon" aria-hidden="true"></span><span data-password-action>Show</span>
                    </button>
            </div>
        </div>
                    </div>
                    <asp:Label ID="labelMsg" runat="server" CssClass="field-error sign-in-error" role="alert" />
                    <asp:Button ID="SignInButton" runat="server" CssClass="quiz-button w-100" Text="Sign in" OnClick="SignIn" data-validate-submit="section" />
                </div>
            </section>
            <div class="login-art" aria-hidden="true">
                <div class="login-art__stage">
                    <span class="login-art__tile login-art__tile--top"></span>
                    <span class="login-art__tile login-art__tile--bottom"></span>
                    <span class="login-art__line login-art__line--one"></span>
                    <span class="login-art__line login-art__line--two"></span>
                    <span class="login-art__line login-art__line--three"></span>
                    <span class="login-art__line login-art__line--four"></span>
                    <div class="login-art__sheet">
                        <div class="login-art__heading"><span class="login-art__check"></span><span></span></div>
                        <div class="login-art__choice"><span class="login-art__circle"></span><span class="login-art__dots"></span></div>
                        <div class="login-art__choice login-art__choice--selected"><span class="login-art__circle"></span><span class="login-art__dots"></span></div>
                        <div class="login-art__choice"><span class="login-art__circle"></span><span class="login-art__dots"></span></div>
                    </div>
                </div>
            </div>
        </main>
    </form>
    <script src='<%= ResolveUrl("~/Scripts/quiz-ui.js") %>' defer></script>
</body>
</html>
