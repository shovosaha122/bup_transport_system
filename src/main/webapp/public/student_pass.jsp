<%@ page import="dao.BusPassDAO, model.BusPass" %>
<%@ include file="header.jsp" %>

<%
String sid = (String) session.getAttribute("userId");
BusPass pass = BusPassDAO.getByStudentId(sid);
%>

<div class="container">
    <h2>My Bus Pass</h2>

    <div class="card">
    <% if(pass == null) { %>

        <p>No bus pass found.</p>

    <% } else { %>
        <p><strong>Pass Type:</strong> <%= pass.getPassType() %></p>
        <p><strong>Issue Date:</strong> <%= pass.getIssueDate() %></p>
        <p><strong>Expiry:</strong> <%= pass.getExpiryDate() %></p>
    <% } %>
    </div>
</div>
