<%@ Control Language="C#" %>
<%@ Import Namespace="System.Collections.Generic" %>
<%@ Import Namespace="System.Linq" %>
<script runat="server">
    protected GridView PagedGrid
    {
        get { return (GridView)NamingContainer.NamingContainer; }
    }

    protected IEnumerable<int> PageNumbers
    {
        get
        {
            int last = PagedGrid.PageCount;
            int current = PagedGrid.PageIndex + 1;

            if (last <= 5)
                return Enumerable.Range(1, last);

            if (current <= 3)
                return new[] { 1, 2, 3, 4, 0, last };

            if (current >= last - 2)
                return new[] { 1, 0, last - 3, last - 2, last - 1, last };

            return new[] { 1, 0, current - 1, current, current + 1, 0, last };
        }
    }

    protected void ForwardPageCommand(object sender, RepeaterCommandEventArgs args)
    {
        RaiseBubbleEvent(args.CommandSource, args);
    }
</script>

<nav class="quiz-pagination" aria-label="Pagination">
    <div class="quiz-pagination__links">
        <asp:LinkButton ID="PreviousPage" runat="server" CommandName="Page" CommandArgument="Prev" CausesValidation="false" CssClass="quiz-page"
            Enabled='<%# PagedGrid.PageIndex > 0 %>' aria-disabled='<%# PagedGrid.PageIndex == 0 ? "true" : "false" %>' aria-label="Previous page" ToolTip="Previous page">
            <span class="quiz-arrow quiz-arrow--back" aria-hidden="true"></span>
        </asp:LinkButton>
        <asp:Repeater ID="Pages" runat="server" DataSource="<%# PageNumbers %>" OnItemCommand="ForwardPageCommand">
            <ItemTemplate>
                <asp:Label ID="PageGap" runat="server" CssClass="quiz-page-gap" Text="&hellip;" aria-hidden="true"
                    Visible='<%# (int)Container.DataItem == 0 %>' />
                <asp:Label ID="CurrentPage" runat="server" CssClass="quiz-page quiz-page--current" aria-current="page"
                    Text='<%# Container.DataItem.ToString() %>' Visible='<%# (int)Container.DataItem == PagedGrid.PageIndex + 1 %>' />
                <asp:LinkButton ID="PageLink" runat="server" CommandName="Page" CausesValidation="false" CssClass="quiz-page"
                    Text='<%# Container.DataItem.ToString() %>' CommandArgument='<%# Container.DataItem.ToString() %>'
                    Visible='<%# (int)Container.DataItem > 0 && (int)Container.DataItem != PagedGrid.PageIndex + 1 %>' aria-label='<%# "Page " + Container.DataItem %>' />
            </ItemTemplate>
        </asp:Repeater>
        <asp:LinkButton ID="NextPage" runat="server" CommandName="Page" CommandArgument="Next" CausesValidation="false" CssClass="quiz-page"
            Enabled='<%# PagedGrid.PageIndex + 1 < PagedGrid.PageCount %>' aria-disabled='<%# PagedGrid.PageIndex + 1 >= PagedGrid.PageCount ? "true" : "false" %>' aria-label="Next page" ToolTip="Next page">
            <span class="quiz-arrow" aria-hidden="true"></span>
        </asp:LinkButton>
    </div>
</nav>
