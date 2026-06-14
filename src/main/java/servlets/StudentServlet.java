package servlets;

import dao.StudentDAO; import models.Student;

import javax.servlet.*; import javax.servlet.annotation.WebServlet; import javax.servlet.http.*;

import java.io.IOException; import java.util.List;

@WebServlet("/student")
public class StudentServlet extends HttpServlet {

    private StudentDAO dao=new StudentDAO();

    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action=req.getParameter("action");
        try{
            if("new".equals(action)){ req.getRequestDispatcher("/student/form.jsp").forward(req,resp); return; }
            if("edit".equals(action)){ String id=req.getParameter("id"); req.setAttribute("student", dao.findById(id)); req.getRequestDispatcher("/student/form.jsp").forward(req,resp); return; }
            if("delete".equals(action)){ 
                dao.delete(req.getParameter("id")); 
                req.getSession().setAttribute("message", "Student **deleted** successfully!"); // Message for delete
                resp.sendRedirect(req.getContextPath()+"/student"); 
                return; 
            }
            req.setAttribute("students", dao.listAll()); req.getRequestDispatcher("/student/list.jsp").forward(req,resp);
        }catch(Exception e){ throw new ServletException(e); }
    }

    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try{
            // 1. Get the student ID. If null, it's a creation attempt.
            String id=req.getParameter("student_id");
            
            Student s=new Student();
            s.setStudent_id(id); 
            s.setName(req.getParameter("name")); 
            s.setDepartment_id(req.getParameter("department_id")); 
            s.setEmail(req.getParameter("email")); 
            s.setPhone(req.getParameter("phone"));
            
            String ay=req.getParameter("admission_year"); 
            if(ay!=null && !ay.isEmpty()) {
                 s.setAdmission_year(Integer.parseInt(ay));
            }
            
            s.setStudent_pass(req.getParameter("student_pass"));
            
            String message;
            
            // 2. Determine create or update based on whether 'id' was present/not
            // For creation, 'id' will be null or empty from the form.
            if(id == null || id.isEmpty()) {
                dao.create(s);
                message = "Student added successfully!";
            } else {
                dao.update(s);
                message = "Student updated successfully!";
            }

            // Set message in session scope before redirecting
            req.getSession().setAttribute("message", message);
            
            // 3. FIX: Redirect to the servlet mapping (/student) to trigger doGet and display the list
            resp.sendRedirect(req.getContextPath()+"/student");
            
        }catch(Exception e){ 
            req.getSession().setAttribute("error", "Error processing Student form: " + e.getMessage());
            // Redirect back to list page to show error (or form if you prefer)
            resp.sendRedirect(req.getContextPath()+"/student");
            // throw new ServletException(e); // Throwing the exception after redirect can cause issues
        }
    }
}