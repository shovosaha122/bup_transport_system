<%@ page session="true" %>
<%
String name = (String) session.getAttribute("userName");
String role = (String) session.getAttribute("role");
if(name == null) {
    response.sendRedirect("../login.jsp");
    return;
}
%>

<link rel="stylesheet" href="public.css">

<div class="topbar">
    <div style="display:flex; align-items:center;">
        <img src="../bup_logo.png" alt="">
        <h3 style="margin-left:15px;">BUP Transport System</h3>
    </div>

    <div>
        <span style="margin-right:20px;"><%= name %> ( <%= role %> )</span>
        <a href="../logout">Logout</a>
    </div>
</div>
