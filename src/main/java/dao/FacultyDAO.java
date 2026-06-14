package dao;
import utils.DBUtil; import models.Faculty; import java.sql.*; import java.util.*;
public class FacultyDAO {
    public List<Faculty> listAll() throws Exception {
        List<Faculty> list=new ArrayList<>();
        String sql="SELECT * FROM faculty ORDER BY faculty_id";
        try(Connection c=DBUtil.getConnection(); PreparedStatement ps=c.prepareStatement(sql); ResultSet rs=ps.executeQuery()){
            while(rs.next()){
                Faculty f=new Faculty();
                f.setFaculty_id(rs.getInt("faculty_id"));
                f.setName(rs.getString("name"));
                f.setDepartment_id(rs.getString("department_id"));
                f.setDesignation(rs.getString("designation"));
                f.setEmail(rs.getString("email"));
                f.setPhone(rs.getString("phone"));
                f.setFaculty_pass(rs.getString("faculty_pass"));
                list.add(f);
            }
        }
        return list;
    }
    public void create(Faculty f) throws Exception {
        String sql="INSERT INTO faculty(faculty_id,name,department_id,designation,email,phone,faculty_pass) VALUES(?,?,?,?,?,?,?)";
        try(Connection c=DBUtil.getConnection(); PreparedStatement ps=c.prepareStatement(sql)){
            ps.setInt(1,f.getFaculty_id()); ps.setString(2,f.getName()); ps.setString(3,f.getDepartment_id()); ps.setString(4,f.getDesignation()); ps.setString(5,f.getEmail()); ps.setString(6,f.getPhone()); ps.setString(7,f.getFaculty_pass()); ps.executeUpdate();
        }
    }
    public Faculty findById(int id) throws Exception {
        String sql="SELECT * FROM faculty WHERE faculty_id=?";
        try(Connection c=DBUtil.getConnection(); PreparedStatement ps=c.prepareStatement(sql)){ ps.setInt(1,id);
            try(ResultSet rs=ps.executeQuery()){ if(rs.next()){ Faculty f=new Faculty(); f.setFaculty_id(rs.getInt("faculty_id")); f.setName(rs.getString("name")); f.setDepartment_id(rs.getString("department_id")); f.setDesignation(rs.getString("designation")); f.setEmail(rs.getString("email")); f.setPhone(rs.getString("phone")); f.setFaculty_pass(rs.getString("faculty_pass")); return f; } } }
        return null;
    }
    public void update(Faculty f) throws Exception {
        String sql="UPDATE faculty SET name=?,department_id=?,designation=?,email=?,phone=?,faculty_pass=? WHERE faculty_id=?";
        try(Connection c=DBUtil.getConnection(); PreparedStatement ps=c.prepareStatement(sql)){
            ps.setString(1,f.getName()); ps.setString(2,f.getDepartment_id()); ps.setString(3,f.getDesignation()); ps.setString(4,f.getEmail()); ps.setString(5,f.getPhone()); ps.setString(6,f.getFaculty_pass()); ps.setInt(7,f.getFaculty_id()); ps.executeUpdate();
        }
    }
    public void delete(int id) throws Exception { try(Connection c=DBUtil.getConnection(); PreparedStatement ps=c.prepareStatement("DELETE FROM faculty WHERE faculty_id=?")){ps.setInt(1,id);ps.executeUpdate();} }
}
