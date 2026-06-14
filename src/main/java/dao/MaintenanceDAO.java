package dao;
import utils.DBUtil; import models.Maintenance; import java.sql.*; import java.util.*;
public class MaintenanceDAO {
    public List<Maintenance> listAll() throws Exception {
        List<Maintenance> list=new ArrayList<>();
        String sql="SELECT * FROM maintenance ORDER BY maintenance_id";
        try(Connection c=DBUtil.getConnection(); PreparedStatement ps=c.prepareStatement(sql); ResultSet rs=ps.executeQuery()){
            while(rs.next()){
                Maintenance m=new Maintenance();
                m.setMaintenance_id(rs.getInt("maintenance_id"));
                m.setMaintenance_date(rs.getDate("maintenance_date"));
                m.setBus_id(rs.getInt("bus_id"));
                m.setMaintenance_type(rs.getString("maintenance_type"));
                m.setCost(rs.getBigDecimal("cost"));
                m.setDescription(rs.getString("description"));
                m.setNext_maintenance(rs.getDate("next_maintenance"));
                list.add(m);
            }
        }
        return list;
    }
    public void create(Maintenance m) throws Exception {
        String sql="INSERT INTO maintenance(maintenance_id,maintenance_date,bus_id,maintenance_type,cost,description,next_maintenance) VALUES(?,?,?,?,?,?,?)";
        try(Connection c=DBUtil.getConnection(); PreparedStatement ps=c.prepareStatement(sql)){
            ps.setInt(1,m.getMaintenance_id()); ps.setDate(2,m.getMaintenance_date()); ps.setInt(3,m.getBus_id()); ps.setString(4,m.getMaintenance_type()); ps.setBigDecimal(5,m.getCost()); ps.setString(6,m.getDescription()); ps.setDate(7,m.getNext_maintenance()); ps.executeUpdate();
        }
    }
    public Maintenance findById(int id) throws Exception {
        String sql="SELECT * FROM maintenance WHERE maintenance_id=?";
        try(Connection c=DBUtil.getConnection(); PreparedStatement ps=c.prepareStatement(sql)){ ps.setInt(1,id);
            try(ResultSet rs=ps.executeQuery()){ if(rs.next()){ Maintenance m=new Maintenance(); m.setMaintenance_id(rs.getInt("maintenance_id")); m.setMaintenance_date(rs.getDate("maintenance_date")); m.setBus_id(rs.getInt("bus_id")); m.setMaintenance_type(rs.getString("maintenance_type")); m.setCost(rs.getBigDecimal("cost")); m.setDescription(rs.getString("description")); m.setNext_maintenance(rs.getDate("next_maintenance")); return m; } } }
        return null;
    }
    public void update(Maintenance m) throws Exception {
        String sql="UPDATE maintenance SET maintenance_date=?,bus_id=?,maintenance_type=?,cost=?,description=?,next_maintenance=? WHERE maintenance_id=?";
        try(Connection c=DBUtil.getConnection(); PreparedStatement ps=c.prepareStatement(sql)){
            ps.setDate(1,m.getMaintenance_date()); ps.setInt(2,m.getBus_id()); ps.setString(3,m.getMaintenance_type()); ps.setBigDecimal(4,m.getCost()); ps.setString(5,m.getDescription()); ps.setDate(6,m.getNext_maintenance()); ps.setInt(7,m.getMaintenance_id()); ps.executeUpdate();
        }
    }
    public void delete(int id) throws Exception { try(Connection c=DBUtil.getConnection(); PreparedStatement ps=c.prepareStatement("DELETE FROM maintenance WHERE maintenance_id=?")){ps.setInt(1,id);ps.executeUpdate();} }
}
