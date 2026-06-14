package dao;
import utils.DBUtil; import models.Driver; import java.sql.*; import java.util.*;
public class DriverDAO {
    public List<Driver> listAll() throws Exception {
        List<Driver> list=new ArrayList<>();
        String sql="SELECT * FROM driver ORDER BY driver_id";
        try(Connection c=DBUtil.getConnection(); PreparedStatement ps=c.prepareStatement(sql); ResultSet rs=ps.executeQuery()){
            while(rs.next()){
                Driver d=new Driver();
                d.setDriver_id(rs.getInt("driver_id"));
                d.setName(rs.getString("name"));
                d.setPhone(rs.getString("phone"));
                d.setEmail(rs.getString("email"));
                d.setJoin_date(rs.getDate("join_date"));
                d.setLicense_number(rs.getString("license_number"));
                d.setExpiry_date(rs.getDate("expiry_date"));
                list.add(d);
            }
        }
        return list;
    }
    public void create(Driver d) throws Exception {
        String sql="INSERT INTO driver(driver_id,name,phone,email,join_date,license_number,expiry_date) VALUES(?,?,?,?,?,?,?)";
        try(Connection c=DBUtil.getConnection(); PreparedStatement ps=c.prepareStatement(sql)){
            ps.setInt(1,d.getDriver_id()); ps.setString(2,d.getName()); ps.setString(3,d.getPhone()); ps.setString(4,d.getEmail());
            ps.setDate(5,d.getJoin_date()); ps.setString(6,d.getLicense_number()); ps.setDate(7,d.getExpiry_date()); ps.executeUpdate();
        }
    }
    public Driver findById(int id) throws Exception {
        String sql="SELECT * FROM driver WHERE driver_id=?";
        try(Connection c=DBUtil.getConnection(); PreparedStatement ps=c.prepareStatement(sql)){ ps.setInt(1,id);
            try(ResultSet rs=ps.executeQuery()){ if(rs.next()){ Driver d=new Driver(); d.setDriver_id(rs.getInt("driver_id")); d.setName(rs.getString("name")); d.setPhone(rs.getString("phone")); d.setEmail(rs.getString("email")); d.setJoin_date(rs.getDate("join_date")); d.setLicense_number(rs.getString("license_number")); d.setExpiry_date(rs.getDate("expiry_date")); return d; } } }
        return null;
    }
    public void update(Driver d) throws Exception {
        String sql="UPDATE driver SET name=?,phone=?,email=?,join_date=?,license_number=?,expiry_date=? WHERE driver_id=?";
        try(Connection c=DBUtil.getConnection(); PreparedStatement ps=c.prepareStatement(sql)){
            ps.setString(1,d.getName()); ps.setString(2,d.getPhone()); ps.setString(3,d.getEmail()); ps.setDate(4,d.getJoin_date()); ps.setString(5,d.getLicense_number()); ps.setDate(6,d.getExpiry_date()); ps.setInt(7,d.getDriver_id()); ps.executeUpdate();
        }
    }
    public void delete(int id) throws Exception { try(Connection c=DBUtil.getConnection(); PreparedStatement ps=c.prepareStatement("DELETE FROM driver WHERE driver_id=?")){ps.setInt(1,id);ps.executeUpdate();} }
}
