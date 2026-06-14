package dao;
import utils.DBUtil; import models.BusPass; import java.sql.*; import java.util.*;
public class BusPassDAO {
    
    // 1. listAll() - FIX: Read student_id as Integer
    public List<BusPass> listAll() throws Exception {
        List<BusPass> list=new ArrayList<>();
        String sql="SELECT * FROM bus_pass ORDER BY pass_id";
        try(Connection c=DBUtil.getConnection(); PreparedStatement ps=c.prepareStatement(sql); ResultSet rs=ps.executeQuery()){
            while(rs.next()){
                BusPass p=new BusPass();
                p.setPass_id(rs.getInt("pass_id"));
                p.setPass_type(rs.getString("pass_type"));
                p.setIssue_date(rs.getDate("issue_date"));
                p.setExpiry_date(rs.getDate("expiry_date"));
                
                // FIX: Use getObject and cast to Integer
                p.setStudent_id((Integer)rs.getObject("student_id"));
                
                p.setStaff_id((Integer)rs.getObject("staff_id"));
                p.setFaculty_id((Integer)rs.getObject("faculty_id"));
                list.add(p);
            }
        }
        return list;
    }
    
    // 2. create() - FIX: Write student_id as Integer/Null
    public void create(BusPass p) throws Exception {
        String sql="INSERT INTO bus_pass(pass_id,pass_type,issue_date,expiry_date,student_id,staff_id,faculty_id) VALUES(?,?,?,?,?,?,?)";
        try(Connection c=DBUtil.getConnection(); PreparedStatement ps=c.prepareStatement(sql)){
            ps.setInt(1,p.getPass_id()); 
            ps.setString(2,p.getPass_type()); 
            ps.setDate(3,p.getIssue_date()); 
            ps.setDate(4,p.getExpiry_date());
            
            // FIX: Check for null and use setInt/setNull
            if(p.getStudent_id()!=null) ps.setInt(5,p.getStudent_id()); 
            else ps.setNull(5, Types.INTEGER);
            
            if(p.getStaff_id()!=null) ps.setInt(6,p.getStaff_id()); 
            else ps.setNull(6, Types.INTEGER);
            
            if(p.getFaculty_id()!=null) ps.setInt(7,p.getFaculty_id()); 
            else ps.setNull(7, Types.INTEGER);
            
            ps.executeUpdate();
        }
    }
    
    // 3. findById() - FIX: Read student_id as Integer
    public BusPass findById(int id) throws Exception {
        String sql="SELECT * FROM bus_pass WHERE pass_id=?";
        try(Connection c=DBUtil.getConnection(); PreparedStatement ps=c.prepareStatement(sql)){ 
            ps.setInt(1,id);
            try(ResultSet rs=ps.executeQuery()){ 
                if(rs.next()){ 
                    BusPass p=new BusPass(); 
                    p.setPass_id(rs.getInt("pass_id")); 
                    p.setPass_type(rs.getString("pass_type")); 
                    p.setIssue_date(rs.getDate("issue_date")); 
                    p.setExpiry_date(rs.getDate("expiry_date")); 
                    
                    // FIX: Use getObject and cast to Integer
                    p.setStudent_id((Integer)rs.getObject("student_id")); 
                    
                    p.setStaff_id((Integer)rs.getObject("staff_id")); 
                    p.setFaculty_id((Integer)rs.getObject("faculty_id")); 
                    return p; 
                } 
            } 
        }
        return null;
    }
    
    // 4. update() - FIX: Write student_id as Integer/Null
    public void update(BusPass p) throws Exception {
        String sql="UPDATE bus_pass SET pass_type=?,issue_date=?,expiry_date=?,student_id=?,staff_id=?,faculty_id=? WHERE pass_id=?";
        try(Connection c=DBUtil.getConnection(); PreparedStatement ps=c.prepareStatement(sql)){
            ps.setString(1,p.getPass_type()); 
            ps.setDate(2,p.getIssue_date()); 
            ps.setDate(3,p.getExpiry_date()); 
            
            // FIX: Check for null and use setInt/setNull
            if(p.getStudent_id()!=null) ps.setInt(4,p.getStudent_id()); 
            else ps.setNull(4, Types.INTEGER);
            
            if(p.getStaff_id()!=null) ps.setInt(5,p.getStaff_id()); 
            else ps.setNull(5, Types.INTEGER);
            
            if(p.getFaculty_id()!=null) ps.setInt(6,p.getFaculty_id()); 
            else ps.setNull(6, Types.INTEGER);
            
            ps.setInt(7,p.getPass_id()); 
            ps.executeUpdate();
        }
    }
    
    public void delete(int id) throws Exception { 
        try(Connection c=DBUtil.getConnection(); PreparedStatement ps=c.prepareStatement("DELETE FROM bus_pass WHERE pass_id=?")){
            ps.setInt(1,id);
            ps.executeUpdate();
        } 
    }
}