package dao;
import utils.DBUtil; import models.Route;
import java.sql.*; import java.util.*;
public class RouteDAO {
    public List<Route> listAll() throws Exception {
        List<Route> list=new ArrayList<>();
        String sql="SELECT * FROM route ORDER BY route_id";
        try(Connection c=DBUtil.getConnection(); PreparedStatement ps=c.prepareStatement(sql); ResultSet rs=ps.executeQuery()){
            while(rs.next()){
                Route r=new Route();
                r.setRoute_id(rs.getInt("route_id"));
                r.setRoute_name(rs.getString("route_name"));
                r.setStart_location(rs.getString("start_location"));
                r.setEnd_location(rs.getString("end_location"));
                r.setDistance_km(rs.getBigDecimal("distance_km"));
                r.setEstimated_duration_min((Integer)rs.getObject("estimated_duration_min"));
                r.setDescription(rs.getString("description"));
                list.add(r);
            }
        }
        return list;
    }
    public void create(Route r) throws Exception {
        String sql="INSERT INTO route(route_id,route_name,start_location,end_location,distance_km,estimated_duration_min,description) VALUES(?,?,?,?,?,?,?)";
        try(Connection c=DBUtil.getConnection(); PreparedStatement ps=c.prepareStatement(sql)){
            ps.setInt(1,r.getRoute_id());
            ps.setString(2,r.getRoute_name());
            ps.setString(3,r.getStart_location());
            ps.setString(4,r.getEnd_location());
            ps.setBigDecimal(5,r.getDistance_km());
            if(r.getEstimated_duration_min()!=null) ps.setInt(6,r.getEstimated_duration_min()); else ps.setNull(6, Types.INTEGER);
            ps.setString(7,r.getDescription());
            ps.executeUpdate();
        }
    }
    public Route findById(int id) throws Exception {
        String sql="SELECT * FROM route WHERE route_id=?";
        try(Connection c=DBUtil.getConnection(); PreparedStatement ps=c.prepareStatement(sql)){ ps.setInt(1,id);
            try(ResultSet rs=ps.executeQuery()){ if(rs.next()){ Route r=new Route(); r.setRoute_id(rs.getInt("route_id")); r.setRoute_name(rs.getString("route_name")); r.setStart_location(rs.getString("start_location")); r.setEnd_location(rs.getString("end_location")); r.setDistance_km(rs.getBigDecimal("distance_km")); r.setEstimated_duration_min((Integer)rs.getObject("estimated_duration_min")); r.setDescription(rs.getString("description")); return r; } } }
        return null;
    }
    public void update(Route r) throws Exception {
        String sql="UPDATE route SET route_name=?,start_location=?,end_location=?,distance_km=?,estimated_duration_min=?,description=? WHERE route_id=?";
        try(Connection c=DBUtil.getConnection(); PreparedStatement ps=c.prepareStatement(sql)){
            ps.setString(1,r.getRoute_name()); ps.setString(2,r.getStart_location()); ps.setString(3,r.getEnd_location()); ps.setBigDecimal(4,r.getDistance_km());
            if(r.getEstimated_duration_min()!=null) ps.setInt(5,r.getEstimated_duration_min()); else ps.setNull(5, Types.INTEGER);
            ps.setString(6,r.getDescription()); ps.setInt(7,r.getRoute_id()); ps.executeUpdate();
        }
    }
    public void delete(int id) throws Exception { try(Connection c=DBUtil.getConnection(); PreparedStatement ps=c.prepareStatement("DELETE FROM route WHERE route_id=?")){ps.setInt(1,id);ps.executeUpdate();} }
}
