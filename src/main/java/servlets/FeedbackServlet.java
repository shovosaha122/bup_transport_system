package servlets;

import dao.FeedbackDAO;
import dao.BusDAO;
import models.Feedback;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.Date;

@WebServlet({"/feedback", "/admin/feedback"})
public class FeedbackServlet extends HttpServlet {

    private FeedbackDAO dao = new FeedbackDAO();
    private BusDAO busDao = new BusDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String path = req.getServletPath();
        HttpSession session = req.getSession(false);
        String role = (session == null) ? null : (String) session.getAttribute("role");

        try {
            if ("/admin/feedback".equals(path)) {
                if (!"admin".equals(role)) {
                    resp.sendRedirect(req.getContextPath() + "/login.jsp");
                    return;
                }
                req.setAttribute("feedbacks", dao.listAll());
                req.getRequestDispatcher("/admin/feedback/list.jsp").forward(req, resp);
                return;
            }

            if ("/feedback".equals(path)) {
                // Prevent admin from seeing the user form
                if ("admin".equals(role)) {
                    resp.sendRedirect(req.getContextPath() + "/admin/feedback");
                    return;
                }
                req.setAttribute("buses", busDao.listAll());
                req.getRequestDispatcher("/feedback/form.jsp").forward(req, resp);
                return;
            }

            resp.sendRedirect(req.getContextPath() + "/");
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        try {
            HttpSession session = req.getSession(false);
            String role = (session == null) ? null : (String) session.getAttribute("role");
            String userId = (session == null) ? null : (String) session.getAttribute("userId");

            // Block admin from submitting feedback
            if ("admin".equals(role)) {
                resp.sendRedirect(req.getContextPath() + "/admin/feedback");
                return;
            }

            Feedback f = new Feedback();
            f.setBus_id(Integer.parseInt(req.getParameter("bus_id")));
            f.setUser_type(role == null ? "guest" : role);
            f.setUser_id(userId == null ? "unknown" : userId);
            f.setRating(Integer.parseInt(req.getParameter("rating")));
            f.setComments(req.getParameter("comments"));
            f.setFeedback_date(new Date(System.currentTimeMillis()));

            dao.create(f);

            // after submission go to user page (change path if you want)
            resp.sendRedirect(req.getContextPath() + "/feedback");
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}
