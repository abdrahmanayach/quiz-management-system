<%@ Control Language="C#" %>
<div class="quiz-brand"><span class="brand-mark" aria-hidden="true"></span> Quiz Management</div>
<nav class="admin-nav" aria-label="Administration">
    <a class="admin-nav__link" href='<%= ResolveUrl("~/Pages/Admin/Dashboard.aspx") %>' aria-current='<%= Page.AppRelativeVirtualPath.EndsWith("/Dashboard.aspx", StringComparison.OrdinalIgnoreCase) ? "page" : "false" %>'><span class="quiz-icon quiz-icon--dashboard" aria-hidden="true"></span>Dashboard</a>
    <a class="admin-nav__link" href='<%= ResolveUrl("~/Pages/Admin/AllQuizzes.aspx") %>' aria-current='<%= Page.AppRelativeVirtualPath.EndsWith("/Dashboard.aspx", StringComparison.OrdinalIgnoreCase) || Page.AppRelativeVirtualPath.EndsWith("/AddStudent.aspx", StringComparison.OrdinalIgnoreCase) || Page.AppRelativeVirtualPath.EndsWith("/Results.aspx", StringComparison.OrdinalIgnoreCase) ? "false" : "page" %>'><span class="quiz-icon quiz-icon--quizzes" aria-hidden="true"></span>Quizzes</a>
    <a class="admin-nav__link" href='<%= ResolveUrl("~/Pages/Admin/AddStudent.aspx") %>' aria-current='<%= Page.AppRelativeVirtualPath.EndsWith("/AddStudent.aspx", StringComparison.OrdinalIgnoreCase) ? "page" : "false" %>'><span class="quiz-icon quiz-icon--people" aria-hidden="true"></span>Students</a>
    <a class="admin-nav__link" href='<%= ResolveUrl("~/Pages/Admin/Results.aspx") %>' aria-current='<%= Page.AppRelativeVirtualPath.EndsWith("/Results.aspx", StringComparison.OrdinalIgnoreCase) ? "page" : "false" %>'><span class="quiz-icon quiz-icon--results" aria-hidden="true"></span>Results</a>
</nav>
