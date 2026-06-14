package servlets;

import dao.BusDAO;
import models.Bus;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.Date;
import java.util.List;

@WebServlet("/bus")
public class BusServlet extends HttpServlet {

    private BusDAO dao = new BusDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String action = req.getParameter("action");
        // Get user role from session
        String role = (String) req.getSession().getAttribute("role");
        boolean isAdmin = "admin".equals(role);

        try {
            // --- Admin-Only Actions: new, edit, delete ---
            if (isAdmin) {
                if ("new".equals(action)) {
                    req.getRequestDispatcher("/bus/form.jsp").forward(req, resp);
                    return;
                }

                if ("edit".equals(action)) {
                    int id = Integer.parseInt(req.getParameter("id"));
                    Bus b = dao.findById(id);
                    req.setAttribute("bus", b);
                    req.getRequestDispatcher("/bus/form.jsp").forward(req, resp);
                    return;
                }

                if ("delete".equals(action)) {
                    int id = Integer.parseInt(req.getParameter("id"));
                    dao.delete(id);

                    req.getSession().setAttribute("message", "Bus deleted successfully!");
                    resp.sendRedirect(req.getContextPath() + "/bus");
                    return;
                }
            } else {
                // Non-admin check: If a non-admin tries to access a form/delete action directly via URL, block it.
                if ("new".equals(action) || "edit".equals(action) || "delete".equals(action)) {
                    // Redirect non-admins trying to access admin functions back to the list
                    resp.sendRedirect(req.getContextPath() + "/bus");
                    return;
                }
            }

            // --- Default Action (List View - Accessible by All) ---
            List<Bus> list = dao.listAll();
            req.setAttribute("buses", list);
            req.getRequestDispatcher("/bus/list.jsp").forward(req, resp);

        } catch (Exception e) {
            e.printStackTrace();
            throw new ServletException("Error in doGet operation: " + e.getMessage(), e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String role = (String) req.getSession().getAttribute("role");

        // Security Check: Only administrators can use doPost to modify data
        if (!"admin".equals(role)) {
            resp.sendError(HttpServletResponse.SC_FORBIDDEN, "Access Denied: Only administrators can modify bus records.");
            return;
        }

        try {
            String idStr = req.getParameter("bus_id");
            String capacityStr = req.getParameter("capacity");
            String pd = req.getParameter("purchase_date");

            Bus b = new Bus();
            
            // 1. Handle ID for Update
            if (idStr != null && !idStr.isEmpty()) {
                b.setBus_id(Integer.parseInt(idStr));
            }

            // 2. Set mandatory and simple fields
            b.setBus_number(req.getParameter("bus_number"));
            b.setModel(req.getParameter("model"));
            b.setLicense_plate(req.getParameter("license_plate"));
            b.setStatus(req.getParameter("status"));

            // 3. Handle Capacity
            if (capacityStr != null && !capacityStr.isEmpty()) {
                try {
                    b.setCapacity(Integer.parseInt(capacityStr));
                } catch (NumberFormatException nfe) {
                    throw new IllegalArgumentException("Capacity must be a valid number.", nfe);
                }
            } else {
                 // Set to 0 or handle as required if capacity is mandatory
                 b.setCapacity(0); 
            }
            

            // 4. Handle Purchase Date
            if (pd != null && !pd.isEmpty()) {
                b.setPurchase_date(Date.valueOf(pd));
            }

            // 5. CREATE or UPDATE
            if (idStr == null || idStr.isEmpty()) {
                dao.create(b);
                req.getSession().setAttribute("message", "Bus added successfully!");
            } else {
                dao.update(b);
                req.getSession().setAttribute("message", "Bus updated successfully!");
            }

            resp.sendRedirect(req.getContextPath() + "/bus"); 

        } catch (Exception e) {
            e.printStackTrace();
            throw new ServletException("Error processing bus submission: " + e.getMessage(), e);
        }
    }
}