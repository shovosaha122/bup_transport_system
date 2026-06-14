package servlets;
import dao.MaintenanceDAO; import dao.BusDAO; import models.Maintenance; import models.Bus;
import javax.servlet.*; import javax.servlet.annotation.WebServlet; import javax.servlet.http.*;
import java.io.IOException; import java.sql.Date; import java.util.List;

@WebServlet("/maintenance")
public class MaintenanceServlet extends HttpServlet {
    private MaintenanceDAO dao=new MaintenanceDAO();
    private BusDAO busDao=new BusDAO();
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action=req.getParameter("action");
        try{
            if("new".equals(action)){ req.setAttribute("buses", busDao.listAll()); req.getRequestDispatcher("/maintenance/form.jsp").forward(req,resp); return; }
            if("edit".equals(action)){ int id=Integer.parseInt(req.getParameter("id")); req.setAttribute("maintenance", dao.findById(id)); req.setAttribute("buses", busDao.listAll()); req.getRequestDispatcher("/maintenance/form.jsp").forward(req,resp); return; }
            if("delete".equals(action)){ dao.delete(Integer.parseInt(req.getParameter("id"))); resp.sendRedirect(req.getContextPath()+"/maintenance"); return; }
            req.setAttribute("maintenances", dao.listAll()); req.getRequestDispatcher("/maintenance/list.jsp").forward(req,resp);
        }catch(Exception e){ throw new ServletException(e); }
    }
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try{
            String idStr=req.getParameter("maintenance_id");
            Maintenance m=new Maintenance();
            if(idStr!=null && !idStr.isEmpty()) m.setMaintenance_id(Integer.parseInt(idStr));
            String md=req.getParameter("maintenance_date"); if(md!=null && !md.isEmpty()) m.setMaintenance_date(Date.valueOf(md));
            m.setBus_id(Integer.parseInt(req.getParameter("bus_id")));
            m.setMaintenance_type(req.getParameter("maintenance_type"));
            String cost=req.getParameter("cost"); if(cost!=null && !cost.isEmpty()) m.setCost(new java.math.BigDecimal(cost));
            m.setDescription(req.getParameter("description"));
            String nm=req.getParameter("next_maintenance"); if(nm!=null && !nm.isEmpty()) m.setNext_maintenance(Date.valueOf(nm));
            if(idStr==null || idStr.isEmpty()) dao.create(m); else dao.update(m);
            
            // 5. CREATE or UPDATE
            if (idStr == null || idStr.isEmpty()) {
                dao.create(m);
                req.getSession().setAttribute("message", "Bus added successfully!");
            } else {
                dao.update(m);
                req.getSession().setAttribute("message", "Bus updated successfully!");
            }
            resp.sendRedirect(req.getContextPath()+"/maintenance");
        }catch(Exception e){ throw new ServletException(e); }
    }
}
