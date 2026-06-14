package dao;
import utils.DBUtil; import models.Student; import java.sql.*; import java.util.*;
public class StudentDAO {
    public List<Student> listAll() throws Exception {
        List<Student> list=new ArrayList<>();
        String sql="SELECT * FROM student ORDER BY student_id";
        try(Connection c=DBUtil.getConnection(); PreparedStatement ps=c.prepareStatement(sql); ResultSet rs=ps.executeQuery()){
            while(rs.next()){
                Student s=new Student();
                s.setStudent_id(rs.getString("student_id"));
                s.setName(rs.getString("name"));
                s.setDepartment_id(rs.getString("department_id"));
                s.setEmail(rs.getString("email"));
                s.setPhone(rs.getString("phone"));
                s.setAdmission_year(rs.getInt("admission_year"));
                s.setStudent_pass(rs.getString("student_pass"));
                list.add(s);
            }
        }
        return list;
    }
    public void create(Student s) throws Exception {
        String sql="INSERT INTO student(student_id,name,department_id,email,phone,admission_year,student_pass) VALUES(?,?,?,?,?,?,?)";
        try(Connection c=DBUtil.getConnection(); PreparedStatement ps=c.prepareStatement(sql)){
            ps.setString(1,s.getStudent_id()); ps.setString(2,s.getName()); ps.setString(3,s.getDepartment_id()); ps.setString(4,s.getEmail()); ps.setString(5,s.getPhone()); ps.setInt(6,s.getAdmission_year()); ps.setString(7,s.getStudent_pass()); ps.executeUpdate();
        }
    }
    public Student findById(String id) throws Exception {
        String sql="SELECT * FROM student WHERE student_id=?";
        try(Connection c=DBUtil.getConnection(); PreparedStatement ps=c.prepareStatement(sql)){ ps.setString(1,id);
            try(ResultSet rs=ps.executeQuery()){ if(rs.next()){ Student s=new Student(); s.setStudent_id(rs.getString("student_id")); s.setName(rs.getString("name")); s.setDepartment_id(rs.getString("department_id")); s.setEmail(rs.getString("email")); s.setPhone(rs.getString("phone")); s.setAdmission_year(rs.getInt("admission_year")); s.setStudent_pass(rs.getString("student_pass")); return s; } } }
        return null;
    }
    public void update(Student s) throws Exception {
        String sql="UPDATE student SET name=?,department_id=?,email=?,phone=?,admission_year=?,student_pass=? WHERE student_id=?";
        try(Connection c=DBUtil.getConnection(); PreparedStatement ps=c.prepareStatement(sql)){
            ps.setString(1,s.getName()); ps.setString(2,s.getDepartment_id()); ps.setString(3,s.getEmail()); ps.setString(4,s.getPhone()); ps.setInt(5,s.getAdmission_year()); ps.setString(6,s.getStudent_pass()); ps.setString(7,s.getStudent_id()); ps.executeUpdate();
        }
    }
    public void delete(String id) throws Exception { try(Connection c=DBUtil.getConnection(); PreparedStatement ps=c.prepareStatement("DELETE FROM student WHERE student_id=?")){ps.setString(1,id);ps.executeUpdate();} }
}
