package servlets;

import dao.StaffDAO;
import models.Staff;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.Date;
import java.util.List;

@WebServlet("/staff")
public class StaffServlet extends HttpServlet {

    private StaffDAO dao = new StaffDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String action = req.getParameter("action");

        try {

            if ("new".equals(action)) {
                req.getRequestDispatcher("/staff/form.jsp").forward(req, resp);
                return;
            }

            if ("edit".equals(action)) {
                int id = Integer.parseInt(req.getParameter("id"));
                Staff s = dao.findById(id);
                req.setAttribute("staff", s);
                req.getRequestDispatcher("/staff/form.jsp").forward(req, resp);
                return;
            }

            if ("delete".equals(action)) {
                int id = Integer.parseInt(req.getParameter("id"));
                dao.delete(id);

                req.getSession().setAttribute("message", "Staff deleted successfully!");
                resp.sendRedirect(req.getContextPath() + "/staff");
                return;
            }

            // DEFAULT → LIST STAFF
            List<Staff> list = dao.listAll();
            req.setAttribute("staffs", list);
            req.getRequestDispatcher("/staff/list.jsp").forward(req, resp);

        } catch (Exception e) {
            throw new ServletException("Staff GET Error: " + e.getMessage(), e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        try {
            String idStr = req.getParameter("staff_id");
            boolean isEdit = idStr != null && !idStr.isEmpty();

            Staff s;

            // If update → load existing staff
            if (isEdit) {
                int id = Integer.parseInt(idStr);
                s = dao.findById(id);
                if (s == null) s = new Staff();
                s.setStaff_id(id);
            } else {
                s = new Staff();  // new staff
            }

            // Map common fields
            s.setName(req.getParameter("name"));
            s.setDepartment_id(req.getParameter("department_id"));
            s.setDesignation(req.getParameter("designation"));
            s.setPhone(req.getParameter("phone"));
            s.setEmail(req.getParameter("email"));

            String jd = req.getParameter("join_date");
            if (jd != null && !jd.isEmpty())
                s.setJoin_date(Date.valueOf(jd));

            // PASSWORD HANDLING
            String newPassword = req.getParameter("staff_pass");

            if (isEdit) {
                if (newPassword != null && !newPassword.trim().isEmpty())
                    s.setStaff_pass(newPassword);
                // else keep old password
            } else {
                if (newPassword == null || newPassword.trim().isEmpty())
                    throw new IllegalArgumentException("Password is required for new Staff.");
                s.setStaff_pass(newPassword);
            }

            // DAO ACTION
            if (isEdit) {
                dao.update(s);
                req.getSession().setAttribute("message", "Staff updated successfully!");
            } else {
                dao.create(s);
                req.getSession().setAttribute("message", "Staff added successfully!");
            }

            resp.sendRedirect(req.getContextPath() + "/staff");

        } catch (Exception e) {
            throw new ServletException("Staff POST Error: " + e.getMessage(), e);
        }
    }
}
