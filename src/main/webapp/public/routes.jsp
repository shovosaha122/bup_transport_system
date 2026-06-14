<%@ page import="java.util.*, dao.RouteDAO, model.Route" %>
<%@ include file="header.jsp" %>

<%
List<Route> list = RouteDAO.getAll();
%>

<div class="container">
    <h2>Bus Routes</h2>

    <div class="card">
        <table>
            <tr>
                <th>Name</th>
                <th>Start</th>
                <th>End</th>
                <th>Distance</th>
                <th>Duration</th>
            </tr>

            <% for(Route r : list) { %>
                <tr>
                    <td><%= r.getRouteName() %></td>
                    <td><%= r.getStartLocation() %></td>
                    <td><%= r.getEndLocation() %></td>
                    <td><%= r.getDistanceKm() %> km</td>
                    <td><%= r.getEstimatedDuration() %> mins</td>
                </tr>
            <% } %>
        </table>
    </div>
</div>
