<%@ Page Language="C#" %>
<script runat="server">
    protected override void OnLoad(EventArgs e)
    {
        base.OnLoad(e);
        Response.Redirect(ResolveUrl("~/Pages/Account/Login"), false);
        Context.ApplicationInstance.CompleteRequest();
    }
</script>
