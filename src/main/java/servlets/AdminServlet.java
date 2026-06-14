package servlets;

import dao.AdminDAO;
import models.Admin;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/admin")
public class AdminServlet extends HttpServlet {

    private AdminDAO adminDAO;

    @Override
    public void init() {
        adminDAO = new AdminDAO();
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {

        String action = req.getParameter("action");
        if (action == null) action = "list";

        switch (action) {
            case "new":
                req.getRequestDispatcher("admin/form.jsp").forward(req, res);
                break;

            case "edit":
                int id = Integer.parseInt(req.getParameter("id"));
                Admin existing = adminDAO.getAdminById(id);
                req.setAttribute("admin", existing);
                req.getRequestDispatcher("admin/form.jsp").forward(req, res);
                break;

            case "delete":
                int delId = Integer.parseInt(req.getParameter("id"));
                adminDAO.deleteAdmin(delId);
                res.sendRedirect("admin?action=list");
                break;

            default:
                List<Admin> admins = adminDAO.getAllAdmins();
                req.setAttribute("adminList", admins);
                req.getRequestDispatcher("admin/list.jsp").forward(req, res);
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws IOException, ServletException {

        String idStr = req.getParameter("admin_id");
        String name = req.getParameter("admin_name");
        String pass = req.getParameter("admin_pass");
        String email = req.getParameter("email");
        String phone = req.getParameter("phone");

        Admin admin = new Admin();

        admin.setAdmin_name(name);
        admin.setAdmin_pass(pass);
        admin.setEmail(email);
        admin.setPhone(phone);

        if (idStr == null || idStr.isEmpty()) {
            // Insert
            int newId = (int)((Math.random() * 10000) + 1);
            admin.setAdmin_id(newId);
            adminDAO.insertAdmin(admin);
        } else {
            // Update
            admin.setAdmin_id(Integer.parseInt(idStr));
            adminDAO.updateAdmin(admin);
        }

        res.sendRedirect("admin?action=list");
    }
}
