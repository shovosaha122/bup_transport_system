<%@ page import="java.util.*, dao.ScheduleDAO, model.Schedule" %>
<%@ include file="header.jsp" %>

<%
List<Schedule> list = ScheduleDAO.getAll();
%>

<div class="container">
    <h2>Bus Schedule</h2>

    <div class="card">
        <table>
            <tr>
                <th>Bus ID</th>
                <th>Route ID</th>
                <th>Departure</th>
                <th>Arrival</th>
                <th>Days</th>
            </tr>

            <% for(Schedule s : list) { %>
                <tr>
                    <td><%= s.getBusId() %></td>
                    <td><%= s.getRouteId() %></td>
                    <td><%= s.getDepartureTime() %></td>
                    <td><%= s.getArrivalTime() %></td>
                    <td><%= s.getDaysOfWeek() %></td>
                </tr>
            <% } %>
        </table>
    </div>
</div>
