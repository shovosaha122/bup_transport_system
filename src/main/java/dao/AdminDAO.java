package dao;

import models.Admin;
import utils.DBUtil;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class AdminDAO {

    // LOGIN CHECK (Used in LoginServlet)
    public Admin authenticate(int adminId, String password) {
        Admin admin = null;

        try (Connection conn = DBUtil.getConnection()) {
            String sql = "SELECT * FROM admin WHERE admin_id = ? AND admin_pass = ?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, adminId);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                admin = new Admin(
                        rs.getInt("admin_id"),
                        rs.getString("admin_name"),
                        rs.getString("admin_pass"),
                        rs.getString("email"),
                        rs.getString("phone")
                );
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        return admin;
    }

    // GET ALL ADMINS
    public List<Admin> getAllAdmins() {
        List<Admin> list = new ArrayList<>();

        try (Connection conn = DBUtil.getConnection()) {
            String sql = "SELECT * FROM admin";
            PreparedStatement ps = conn.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Admin admin = new Admin(
                        rs.getInt("admin_id"),
                        rs.getString("admin_name"),
                        rs.getString("admin_pass"),
                        rs.getString("email"),
                        rs.getString("phone")
                );
                list.add(admin);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    // GET ADMIN BY ID
    public Admin getAdminById(int id) {
        Admin admin = null;

        try (Connection conn = DBUtil.getConnection()) {
            String sql = "SELECT * FROM admin WHERE admin_id = ?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, id);

            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                admin = new Admin(
                        rs.getInt("admin_id"),
                        rs.getString("admin_name"),
                        rs.getString("admin_pass"),
                        rs.getString("email"),
                        rs.getString("phone")
                );
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return admin;
    }

    // INSERT ADMIN
    public boolean insertAdmin(Admin admin) {
        try (Connection conn = DBUtil.getConnection()) {
            String sql = "INSERT INTO admin (admin_id, admin_name, admin_pass, email, phone) VALUES (?, ?, ?, ?, ?)";
            PreparedStatement ps = conn.prepareStatement(sql);

            ps.setInt(1, admin.getAdmin_id());
            ps.setString(2, admin.getAdmin_name());
            ps.setString(3, admin.getAdmin_pass());
            ps.setString(4, admin.getEmail());
            ps.setString(5, admin.getPhone());

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    // UPDATE ADMIN
    public boolean updateAdmin(Admin admin) {
        try (Connection conn = DBUtil.getConnection()) {
            String sql = "UPDATE admin SET admin_name=?, admin_pass=?, email=?, phone=? WHERE admin_id=?";
            PreparedStatement ps = conn.prepareStatement(sql);

            ps.setString(1, admin.getAdmin_name());
            ps.setString(2, admin.getAdmin_pass());
            ps.setString(3, admin.getEmail());
            ps.setString(4, admin.getPhone());
            ps.setInt(5, admin.getAdmin_id());

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    // DELETE ADMIN
    public boolean deleteAdmin(int id) {
        try (Connection conn = DBUtil.getConnection()) {
            String sql = "DELETE FROM admin WHERE admin_id=?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, id);

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
}
