<%@ include file="header.jsp" %>

<div class="container">
    <h2>Welcome, <%= session.getAttribute("userName") %>!</h2>

    <div class="card">
        <h3>Available Options</h3>

        <ul>
            <li><a href="schedule.jsp">View Bus Schedule</a></li>
            <li><a href="routes.jsp">View Bus Routes</a></li>
            <li><a href="feedback.jsp">Give Feedback</a></li>

            <% if("student".equals(session.getAttribute("role"))) { %>
                <li><a href="student_pass.jsp">My Bus Pass</a></li>
            <% } %>
        </ul>

    </div>
</div>
