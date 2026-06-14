package dao;
import utils.DBUtil;
import models.Bus;
import java.sql.*;
import java.util.*;

public class BusDAO {
    public List<Bus> listAll() throws Exception {
        List<Bus> list = new ArrayList<>();
        String sql = "SELECT * FROM bus ORDER BY bus_id";
        try(Connection c = DBUtil.getConnection(); PreparedStatement ps = c.prepareStatement(sql); ResultSet rs = ps.executeQuery()){
            while(rs.next()){
                Bus b = new Bus();
                b.setBus_id(rs.getInt("bus_id"));
                b.setBus_number(rs.getString("bus_number"));
                b.setCapacity(rs.getInt("capacity"));
                b.setModel(rs.getString("model"));
                b.setLicense_plate(rs.getString("license_plate"));
                b.setPurchase_date(rs.getDate("purchase_date"));
                b.setStatus(rs.getString("status"));
                list.add(b);
            }
        }
        return list;
    }

    public void create(Bus b) throws Exception {
        String sql = "INSERT INTO bus(bus_id,bus_number,capacity,model,license_plate,purchase_date,status) VALUES(?,?,?,?,?,?,?)";
        try(Connection c = DBUtil.getConnection(); PreparedStatement ps = c.prepareStatement(sql)){
            ps.setInt(1, b.getBus_id());
            ps.setString(2, b.getBus_number());
            ps.setInt(3, b.getCapacity());
            ps.setString(4, b.getModel());
            ps.setString(5, b.getLicense_plate());
            ps.setDate(6, b.getPurchase_date());
            ps.setString(7, b.getStatus());
            ps.executeUpdate();
        }
    }

    public Bus findById(int id) throws Exception {
        String sql = "SELECT * FROM bus WHERE bus_id=?";
        try(Connection c = DBUtil.getConnection(); PreparedStatement ps = c.prepareStatement(sql)){
            ps.setInt(1,id);
            try(ResultSet rs = ps.executeQuery()){
                if(rs.next()){
                    Bus b = new Bus();
                    b.setBus_id(rs.getInt("bus_id"));
                    b.setBus_number(rs.getString("bus_number"));
                    b.setCapacity(rs.getInt("capacity"));
                    b.setModel(rs.getString("model"));
                    b.setLicense_plate(rs.getString("license_plate"));
                    b.setPurchase_date(rs.getDate("purchase_date"));
                    b.setStatus(rs.getString("status"));
                    return b;
                }
            }
        }
        return null;
    }

    public void update(Bus b) throws Exception {
        String sql = "UPDATE bus SET bus_number=?, capacity=?, model=?, license_plate=?, purchase_date=?, status=? WHERE bus_id=?";
        try(Connection c = DBUtil.getConnection(); PreparedStatement ps = c.prepareStatement(sql)){
            ps.setString(1, b.getBus_number());
            ps.setInt(2, b.getCapacity());
            ps.setString(3, b.getModel());
            ps.setString(4, b.getLicense_plate());
            ps.setDate(5, b.getPurchase_date());
            ps.setString(6, b.getStatus());
            ps.setInt(7, b.getBus_id());
            ps.executeUpdate();
        }
    }

    public void delete(int id) throws Exception {
        String sql = "DELETE FROM bus WHERE bus_id=?";
        try(Connection c = DBUtil.getConnection(); PreparedStatement ps = c.prepareStatement(sql)){
            ps.setInt(1, id);
            ps.executeUpdate();
        }
    }
}