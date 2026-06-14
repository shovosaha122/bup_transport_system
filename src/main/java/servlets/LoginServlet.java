package servlets;

import utils.DBUtil;
import java.io.IOException;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // input from form
        String id = request.getParameter("id");
        String password = request.getParameter("password");
        String role = request.getParameter("role");

        if (id == null || id.isEmpty() || password == null || password.isEmpty() || role == null || role.isEmpty()) {
            request.setAttribute("error", "Please provide ID, password and role.");
            request.getRequestDispatcher("login.jsp").forward(request, response);
            return;
        }

        // Map role -> table/columns
        String table = null, idCol = null, passCol = null, nameCol = "name", emailCol = "email", phoneCol = "phone";

        switch (role) {
            case "admin":
                table = "admin"; idCol = "admin_id"; passCol = "admin_pass"; nameCol = "admin_name"; emailCol = "email"; phoneCol = "phone";
                break;
            case "faculty":
                table = "faculty"; idCol = "faculty_id"; passCol = "faculty_pass"; nameCol = "name"; emailCol = "email"; phoneCol = "phone";
                break;
            case "staff":
                table = "staff"; idCol = "staff_id"; passCol = "staff_pass"; nameCol = "name"; emailCol = "email"; phoneCol = "phone";
                break;
            case "student":
                table = "student"; idCol = "student_id"; passCol = "student_pass"; nameCol = "name"; emailCol = "email"; phoneCol = "phone";
                break;
            default:
                request.setAttribute("error", "Invalid role selected.");
                request.getRequestDispatcher("login.jsp").forward(request, response);
                return;
        }

        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {
            conn = DBUtil.getConnection();

            String sql = "SELECT * FROM " + table + " WHERE " + idCol + " = ? AND " + passCol + " = ?";
            ps = conn.prepareStatement(sql);

            // Set id parameter correctly: student_id is VARCHAR; others are INT in schema
            if ("student".equals(role)) {
                ps.setString(1, id);
            } else {
                // try parse int for other roles
                try {
                    ps.setInt(1, Integer.parseInt(id));
                } catch (NumberFormatException nfe) {
                    request.setAttribute("error", "ID must be numeric for selected role.");
                    request.getRequestDispatcher("login.jsp").forward(request, response);
                    return;
                }
            }
            ps.setString(2, password);

            rs = ps.executeQuery();

            if (rs.next()) {
                HttpSession session = request.getSession();
                session.setAttribute("role", role);

                // set common attributes for UI
                if ("admin".equals(role)) {
                    session.setAttribute("admin_id", rs.getInt("admin_id"));
                    session.setAttribute("admin_name", rs.getString("admin_name"));
                    session.setAttribute("admin_email", rs.getString("email"));
                    session.setAttribute("admin_phone", rs.getString("phone"));
                    response.sendRedirect(request.getContextPath() + "/admin/admin_dashboard.jsp");
                    return;
                }

                // faculty
                if ("faculty".equals(role)) {
                    session.setAttribute("faculty_id", rs.getInt("faculty_id"));
                    session.setAttribute("user_id", rs.getInt("faculty_id")); // generic
                    session.setAttribute("user_name", rs.getString("name"));
                    session.setAttribute("email", rs.getString("email"));
                    session.setAttribute("phone", rs.getString("phone"));
                    response.sendRedirect(request.getContextPath() + "/user/user_dashboard.jsp");
                    return;
                }

                // staff
                if ("staff".equals(role)) {
                    session.setAttribute("staff_id", rs.getInt("staff_id"));
                    session.setAttribute("user_id", rs.getInt("staff_id"));
                    session.setAttribute("user_name", rs.getString("name"));
                    session.setAttribute("email", rs.getString("email"));
                    session.setAttribute("phone", rs.getString("phone"));
                    response.sendRedirect(request.getContextPath() + "/user/user_dashboard.jsp");
                    return;
                }

                // student (student_id is varchar)
                if ("student".equals(role)) {
                    session.setAttribute("student_id", rs.getString("student_id"));
                    session.setAttribute("user_id", rs.getString("student_id"));
                    session.setAttribute("user_name", rs.getString("name"));
                    session.setAttribute("email", rs.getString("email"));
                    session.setAttribute("phone", rs.getString("phone"));
                    response.sendRedirect(request.getContextPath() + "/user/user_dashboard.jsp");
                    return;
                }

            } else {
                request.setAttribute("error", "Invalid credentials for selected role.");
                request.getRequestDispatcher("login.jsp").forward(request, response);
                return;
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Server error — please check connection and logs.");
            request.getRequestDispatcher("login.jsp").forward(request, response);
            return;
        } finally {
            try { if (rs != null) rs.close(); } catch (Exception ignored) {}
            try { if (ps != null) ps.close(); } catch (Exception ignored) {}
            try { if (conn != null) conn.close(); } catch (Exception ignored) {}
        }
    }
}
