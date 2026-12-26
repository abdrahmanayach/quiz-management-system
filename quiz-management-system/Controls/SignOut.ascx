<%@ Control Language="C#" %>
<script runat="server">
    private string AccountName
    {
        get { return Session["username"] as string ?? "Account"; }
    }

    protected void SignOut(object sender, EventArgs args)
    {
        Session.Clear();
        Response.Redirect(ResolveUrl("~/Pages/Account/Login.aspx"));
    }
</script>
<details class="quiz-account" data-account-menu>
    <summary class="quiz-account__trigger" aria-label='<%: "Account options for " + AccountName %>'>
        <span class="quiz-account__avatar" aria-hidden="true"><span class="quiz-icon quiz-icon--account"></span></span>
        <span class="quiz-account__name"><%: AccountName %></span>
        <span class="quiz-icon quiz-icon--disclosure" aria-hidden="true"></span>
    </summary>
    <div class="quiz-account__panel">
        <strong class="quiz-account__identity"><%: AccountName %></strong>
        <button type="button" runat="server" onserverclick="SignOut" causesvalidation="false" class="quiz-account__sign-out" data-sign-out="true">
            <span>Sign out</span>
            <span class="quiz-icon quiz-icon--sign-out" aria-hidden="true"></span>
        </button>
    </div>
</details>
<script src='<%= ResolveUrl("~/Scripts/quiz-account-menu.js") %>' defer></script>
