package servlets;

import java.io.IOException;
import javax.servlet.*;
import javax.servlet.http.*;

public class PublicServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("role") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String page = request.getParameter("page");

        if (page == null) {
            response.sendRedirect("public/home.jsp");
            return;
        }

        switch (page) {
            case "schedule":
                response.sendRedirect("public/schedule.jsp");
                break;

            case "routes":
                response.sendRedirect("public/routes.jsp");
                break;

            case "feedback":
                response.sendRedirect("public/feedback.jsp");
                break;

            case "studentpass":
                response.sendRedirect("public/student_pass.jsp");
                break;

            default:
                response.sendRedirect("public/home.jsp");
                break;
        }
    }
}
