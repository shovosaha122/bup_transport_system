package servlets;
import dao.FacultyDAO; import models.Faculty;
import javax.servlet.*; import javax.servlet.annotation.WebServlet; import javax.servlet.http.*;
import java.io.IOException; import java.util.List;

@WebServlet("/faculty")
public class FacultyServlet extends HttpServlet {
    private FacultyDAO dao=new FacultyDAO();
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action=req.getParameter("action");
        try{
            if("new".equals(action)){ req.getRequestDispatcher("/faculty/form.jsp").forward(req,resp); return; }
            if("edit".equals(action)){ int id=Integer.parseInt(req.getParameter("id")); req.setAttribute("faculty", dao.findById(id)); req.getRequestDispatcher("/faculty/form.jsp").forward(req,resp); return; }
            if("delete".equals(action)){ dao.delete(Integer.parseInt(req.getParameter("id"))); resp.sendRedirect(req.getContextPath()+"/faculty"); return; }
            req.setAttribute("faculties", dao.listAll()); req.getRequestDispatcher("/faculty/list.jsp").forward(req,resp);
        }catch(Exception e){ throw new ServletException(e); }
    }
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try{
            String idStr=req.getParameter("faculty_id");
            Faculty f=new Faculty();
            if(idStr!=null && !idStr.isEmpty()) f.setFaculty_id(Integer.parseInt(idStr));
            f.setName(req.getParameter("name")); f.setDepartment_id(req.getParameter("department_id")); f.setDesignation(req.getParameter("designation")); f.setEmail(req.getParameter("email")); f.setPhone(req.getParameter("phone")); f.setFaculty_pass(req.getParameter("faculty_pass"));
            if(idStr==null || idStr.isEmpty()) dao.create(f); else dao.update(f);
            resp.sendRedirect(req.getContextPath()+"/faculty");
        }catch(Exception e){ throw new ServletException(e); }
    }
}
