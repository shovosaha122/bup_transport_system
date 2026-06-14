package servlets;
import dao.RouteDAO; import models.Route;
import javax.servlet.*; import javax.servlet.annotation.WebServlet; import javax.servlet.http.*;
import java.io.IOException; import java.util.List;

@WebServlet("/route")
public class RouteServlet extends HttpServlet {
    private RouteDAO dao = new RouteDAO();
    
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        // Get user role from session
        String role = (String) req.getSession().getAttribute("role"); 
        boolean isAdmin = "admin".equals(role);

        try{
            // --- Admin-Only Actions ---
            if (isAdmin) {
                if("new".equals(action)){ 
                    req.getRequestDispatcher("/route/form.jsp").forward(req,resp); 
                    return; 
                }
                if("edit".equals(action)){ 
                    int id=Integer.parseInt(req.getParameter("id")); 
                    Route r=dao.findById(id); 
                    req.setAttribute("route",r); 
                    req.getRequestDispatcher("/route/form.jsp").forward(req,resp); 
                    return; 
                }
                if("delete".equals(action)){ 
                    int id=Integer.parseInt(req.getParameter("id")); 
                    dao.delete(id); 
                    resp.sendRedirect(req.getContextPath()+"/route"); 
                    return; 
                }
            }
            // ---------------------------

            // --- List Action (Accessible by All) ---
            List<Route> list=dao.listAll(); 
            req.setAttribute("routes",list); 
            req.getRequestDispatcher("/route/list.jsp").forward(req,resp);
        }catch(Exception e){ throw new ServletException(e); }
    }
    
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String role = (String) req.getSession().getAttribute("role");
        
        // Security Check: Only administrators can use doPost to modify data
        if (!"admin".equals(role)) {
            resp.sendError(HttpServletResponse.SC_FORBIDDEN, "Access Denied: Only administrators can modify routes.");
            return;
        }
        
        try{
            String idStr=req.getParameter("route_id");
            Route r=new Route();
            if(idStr!=null && !idStr.isEmpty()) r.setRoute_id(Integer.parseInt(idStr));
            r.setRoute_name(req.getParameter("route_name"));
            r.setStart_location(req.getParameter("start_location"));
            r.setEnd_location(req.getParameter("end_location"));
            
            String dk = req.getParameter("distance_km"); 
            if(dk!=null && !dk.isEmpty()) r.setDistance_km(new java.math.BigDecimal(dk));
            
            String ed = req.getParameter("estimated_duration_min"); 
            if(ed!=null && !ed.isEmpty()) r.setEstimated_duration_min(Integer.parseInt(ed));
            
            r.setDescription(req.getParameter("description"));
            
            if(idStr==null || idStr.isEmpty()) {
                dao.create(r); 
            } else {
                dao.update(r);
            }
            
            resp.sendRedirect(req.getContextPath()+"/route");
        }catch(Exception e){ throw new ServletException(e); }
    }
}