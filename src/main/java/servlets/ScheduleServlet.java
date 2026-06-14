package servlets;
import dao.ScheduleDAO; import dao.BusDAO; import dao.RouteDAO; import models.Schedule; import models.Bus; import models.Route;
import javax.servlet.*; import javax.servlet.annotation.WebServlet; import javax.servlet.http.*;
import java.io.IOException; import java.sql.Time; import java.util.List;

@WebServlet("/schedule")
public class ScheduleServlet extends HttpServlet {
    private ScheduleDAO dao=new ScheduleDAO();
    private BusDAO busDao=new BusDAO();
    private RouteDAO routeDao=new RouteDAO();
    
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action=req.getParameter("action");
        // Get user role from session
        String role = (String) req.getSession().getAttribute("role"); 
        boolean isAdmin = "admin".equals(role);
        
        try{
            // --- Admin-Only Actions: new, edit, delete ---
            if (isAdmin) {
                if("new".equals(action)){
                    req.setAttribute("buses", busDao.listAll());
                    req.setAttribute("routes", routeDao.listAll());
                    req.getRequestDispatcher("/schedule/form.jsp").forward(req,resp); 
                    return;
                }
                if("edit".equals(action)){
                    int id=Integer.parseInt(req.getParameter("id"));
                    req.setAttribute("schedule", dao.findById(id));
                    req.setAttribute("buses", busDao.listAll());
                    req.setAttribute("routes", routeDao.listAll());
                    req.getRequestDispatcher("/schedule/form.jsp").forward(req,resp); 
                    return;
                }
                if("delete".equals(action)){ 
                    dao.delete(Integer.parseInt(req.getParameter("id"))); 
                    resp.sendRedirect(req.getContextPath()+"/schedule"); 
                    return; 
                }
            } else {
                // Non-admin check: If a non-admin tries to access a form/delete action directly via URL, block it.
                if ("new".equals(action) || "edit".equals(action) || "delete".equals(action)) {
                    // Redirect non-admins trying to access admin functions back to the list
                    resp.sendRedirect(req.getContextPath() + "/schedule"); 
                    return; 
                }
            }
            
            // --- Default Action (List View) ---
            req.setAttribute("schedules", dao.listAll());
            req.getRequestDispatcher("/schedule/list.jsp").forward(req,resp);
        }catch(Exception e){ throw new ServletException(e); }
    }
    
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String role = (String) req.getSession().getAttribute("role");
        
        // Security Check: Only administrators can use doPost to modify data
        if (!"admin".equals(role)) {
            resp.sendError(HttpServletResponse.SC_FORBIDDEN, "Access Denied: Only administrators can modify schedules.");
            return;
        }
        
        try{
            String idStr=req.getParameter("schedule_id");
            Schedule s=new Schedule();
            if(idStr!=null && !idStr.isEmpty()) s.setSchedule_id(Integer.parseInt(idStr));
            s.setBus_id(Integer.parseInt(req.getParameter("bus_id")));
            s.setRoute_id(Integer.parseInt(req.getParameter("route_id")));
            
            // Added ":00" for Time.valueOf to handle hh:mm format
            String dt = req.getParameter("departure_time"); 
            if(dt!=null && !dt.isEmpty()) s.setDeparture_time(Time.valueOf(dt + ":00")); 
            
            // Added ":00" for Time.valueOf to handle hh:mm format
            String at = req.getParameter("arrival_time"); 
            if(at!=null && !at.isEmpty()) s.setArrival_time(Time.valueOf(at + ":00")); 
            
            s.setDays_of_week(req.getParameter("days_of_week"));
            
            if(idStr==null || idStr.isEmpty()) dao.create(s); else dao.update(s);
            
            resp.sendRedirect(req.getContextPath()+"/schedule");
        }catch(Exception e){ throw new ServletException(e); }
    }
}