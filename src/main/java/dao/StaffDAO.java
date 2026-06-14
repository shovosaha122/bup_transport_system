package dao;
import utils.DBUtil; import models.Staff; import java.sql.*; import java.util.*;
public class StaffDAO {
    public List<Staff> listAll() throws Exception {
        List<Staff> list=new ArrayList<>();
        String sql="SELECT * FROM staff ORDER BY staff_id";
        try(Connection c=DBUtil.getConnection(); PreparedStatement ps=c.prepareStatement(sql); ResultSet rs=ps.executeQuery()){
            while(rs.next()){
                Staff s=new Staff();
                s.setStaff_id(rs.getInt("staff_id"));
                s.setName(rs.getString("name"));
                s.setDepartment_id(rs.getString("department_id"));
                s.setDesignation(rs.getString("designation"));
                s.setPhone(rs.getString("phone"));
                s.setEmail(rs.getString("email"));
                s.setJoin_date(rs.getDate("join_date"));
                s.setStaff_pass(rs.getString("staff_pass"));
                list.add(s);
            }
        }
        return list;
    }
    public void create(Staff s) throws Exception {
        // FIXED: Removed staff_id from the INSERT statement. DB will auto-generate it.
        String sql="INSERT INTO staff(name,department_id,designation,phone,email,join_date,staff_pass) VALUES(?,?,?,?,?,?,?)";
        
        try(Connection c=DBUtil.getConnection(); PreparedStatement ps=c.prepareStatement(sql)){
            // The parameter indexes have shifted:
            ps.setString(1,s.getName()); 
            ps.setString(2,s.getDepartment_id()); 
            ps.setString(3,s.getDesignation()); 
            ps.setString(4,s.getPhone()); 
            ps.setString(5,s.getEmail()); 
            ps.setDate(6,s.getJoin_date()); 
            ps.setString(7,s.getStaff_pass()); // staff_pass is now parameter 7
            
            ps.executeUpdate();
        }
    }
    public Staff findById(int id) throws Exception {
        String sql="SELECT * FROM staff WHERE staff_id=?";
        try(Connection c=DBUtil.getConnection(); PreparedStatement ps=c.prepareStatement(sql)){ ps.setInt(1,id);
            try(ResultSet rs=ps.executeQuery()){ if(rs.next()){ Staff s=new Staff(); s.setStaff_id(rs.getInt("staff_id")); s.setName(rs.getString("name")); s.setDepartment_id(rs.getString("department_id")); s.setDesignation(rs.getString("designation")); s.setPhone(rs.getString("phone")); s.setEmail(rs.getString("email")); s.setJoin_date(rs.getDate("join_date")); s.setStaff_pass(rs.getString("staff_pass")); return s; } } }
        return null;
    }
    public void update(Staff s) throws Exception {
        String sql="UPDATE staff SET name=?,department_id=?,designation=?,phone=?,email=?,join_date=?,staff_pass=? WHERE staff_id=?";
        try(Connection c=DBUtil.getConnection(); PreparedStatement ps=c.prepareStatement(sql)){
            ps.setString(1,s.getName()); ps.setString(2,s.getDepartment_id()); ps.setString(3,s.getDesignation()); ps.setString(4,s.getPhone()); ps.setString(5,s.getEmail()); ps.setDate(6,s.getJoin_date()); ps.setString(7,s.getStaff_pass()); ps.setInt(8,s.getStaff_id()); ps.executeUpdate();
        }
    }
    public void delete(int id) throws Exception { try(Connection c=DBUtil.getConnection(); PreparedStatement ps=c.prepareStatement("DELETE FROM staff WHERE staff_id=?")){ps.setInt(1,id);ps.executeUpdate();} }
}
