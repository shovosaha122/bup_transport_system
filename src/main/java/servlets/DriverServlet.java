package servlets;

import dao.DriverDAO;
import models.Driver;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.Date;
import java.util.List;

@WebServlet("/driver")
public class DriverServlet extends HttpServlet {

    private DriverDAO dao = new DriverDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String action = req.getParameter("action");

        try {
            if ("new".equals(action)) {
                req.getRequestDispatcher("/driver/form.jsp").forward(req, resp);
                return;
            }

            if ("edit".equals(action)) {
                int id = Integer.parseInt(req.getParameter("id"));
                Driver d = dao.findById(id);
                req.setAttribute("driver", d);
                req.getRequestDispatcher("/driver/form.jsp").forward(req, resp);
                return;
            }

            if ("delete".equals(action)) {
                int id = Integer.parseInt(req.getParameter("id"));
                dao.delete(id);
                req.getSession().setAttribute("message", "Driver deleted successfully!");
                resp.sendRedirect(req.getContextPath() + "/driver");
                return;
            }

            // default: show list
            List<Driver> list = dao.listAll();
            req.setAttribute("drivers", list);
            req.getRequestDispatcher("/driver/list.jsp").forward(req, resp);

        } catch (Exception e) {
            throw new ServletException("Driver GET Error: " + e.getMessage(), e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        try {
            String idStr = req.getParameter("driver_id");

            Driver d = new Driver();

            // If editing
            boolean isEdit = idStr != null && !idStr.isEmpty();
            if (isEdit) {
                d.setDriver_id(Integer.parseInt(idStr));
            }

            d.setName(req.getParameter("name"));
            d.setPhone(req.getParameter("phone"));
            d.setEmail(req.getParameter("email"));

            String jd = req.getParameter("join_date");
            if (jd != null && !jd.isEmpty()) {
                d.setJoin_date(Date.valueOf(jd));
            }

            d.setLicense_number(req.getParameter("license_number"));

            String ex = req.getParameter("expiry_date");
            if (ex != null && !ex.isEmpty()) {
                d.setExpiry_date(Date.valueOf(ex));
            }

            // CREATE or UPDATE
            if (!isEdit) {
                dao.create(d);
                req.getSession().setAttribute("message", "Driver added successfully!");
            } else {
                dao.update(d);
                req.getSession().setAttribute("message", "Driver updated successfully!");
            }

            resp.sendRedirect(req.getContextPath() + "/driver");

        } catch (Exception e) {
            throw new ServletException("Driver POST Error: " + e.getMessage(), e);
        }
    }
}
