package servlets;
import dao.BusPassDAO; import models.BusPass;
import javax.servlet.*; import javax.servlet.annotation.WebServlet; import javax.servlet.http.*;
import java.io.IOException; import java.sql.Date; import java.util.List;

@WebServlet("/buspass")
public class BusPassServlet extends HttpServlet {
    private BusPassDAO dao = new BusPassDAO();
    
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        try{
            if("new".equals(action)){ 
                req.getRequestDispatcher("/buspass/form.jsp").forward(req,resp); 
                return; 
            }
            if("edit".equals(action)){ 
                int id = Integer.parseInt(req.getParameter("id")); 
                req.setAttribute("buspass", dao.findById(id)); 
                req.getRequestDispatcher("/buspass/form.jsp").forward(req,resp); 
                return; 
            }
            if("delete".equals(action)){ 
                dao.delete(Integer.parseInt(req.getParameter("id"))); 
                resp.sendRedirect(req.getContextPath()+"/buspass"); 
                return; 
            }
            req.setAttribute("passes", dao.listAll()); 
            req.getRequestDispatcher("/buspass/list.jsp").forward(req,resp);
        }catch(Exception e){ 
            throw new ServletException(e); 
        }
    }
    
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try{
            String idStr = req.getParameter("pass_id");
            BusPass p = new BusPass();
            String message;

            // 1. Set Pass ID if available (for update)
            if(idStr!=null && !idStr.isEmpty()) {
                p.setPass_id(Integer.parseInt(idStr));
            }
            
            // 2. Set general fields
            p.setPass_type(req.getParameter("pass_type"));
            
            String idate = req.getParameter("issue_date"); 
            if(idate!=null && !idate.isEmpty()) p.setIssue_date(Date.valueOf(idate));
            
            String ed = req.getParameter("expiry_date"); 
            if(ed!=null && !ed.isEmpty()) p.setExpiry_date(Date.valueOf(ed));
            
            
            // 3. CORRECTED ID HANDLING FOR STUDENT, STAFF, AND FACULTY
            
            // Student ID (FIXED: Handles empty string and typo)
            String sIdStr = req.getParameter("student_id"); 
            if(sIdStr != null && !sIdStr.isEmpty()){ // Corrected method call: .isEmpty()
                p.setStudent_id(Integer.parseInt(sIdStr)); 
            } else {
                p.setStudent_id(null);
            }
            
            // Staff ID
            String staffIdStr = req.getParameter("staff_id"); 
            p.setStaff_id((staffIdStr != null && !staffIdStr.isEmpty()) ? Integer.parseInt(staffIdStr) : null);
            
            // Faculty ID
            String fIdStr = req.getParameter("faculty_id"); 
            p.setFaculty_id((fIdStr != null && !fIdStr.isEmpty()) ? Integer.parseInt(fIdStr) : null);
            
            
            // 4. Perform DAO operation
            if(idStr == null || idStr.isEmpty()) {
                dao.create(p);
                message = "BusPass added successfully!";
            } else {
                dao.update(p);
                message = "BusPass updated successfully!";
            }
            
            // 5. Redirect and set success message
            req.getSession().setAttribute("message", message);
            resp.sendRedirect(req.getContextPath()+"/buspass");
            
        }catch(Exception e){ 
            // Optional: Set an error message before throwing
            req.getSession().setAttribute("error", "Error processing BusPass form: " + e.getMessage());
            throw new ServletException(e); 
        }
    }
}