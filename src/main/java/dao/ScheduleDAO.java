package dao;
import utils.DBUtil; import models.Schedule; import java.sql.*; import java.util.*;
public class ScheduleDAO {
    public List<Schedule> listAll() throws Exception {
        List<Schedule> list=new ArrayList<>();
        String sql="SELECT * FROM schedule ORDER BY schedule_id";
        try(Connection c=DBUtil.getConnection(); PreparedStatement ps=c.prepareStatement(sql); ResultSet rs=ps.executeQuery()){
            while(rs.next()){
                Schedule s=new Schedule();
                s.setSchedule_id(rs.getInt("schedule_id"));
                s.setBus_id(rs.getInt("bus_id"));
                s.setRoute_id(rs.getInt("route_id"));
                s.setDeparture_time(rs.getTime("departure_time"));
                s.setArrival_time(rs.getTime("arrival_time"));
                s.setDays_of_week(rs.getString("days_of_week"));
                list.add(s);
            }
        }
        return list;
    }
    public void create(Schedule s) throws Exception {
        String sql="INSERT INTO schedule(schedule_id,bus_id,route_id,departure_time,arrival_time,days_of_week) VALUES(?,?,?,?,?,?)";
        try(Connection c=DBUtil.getConnection(); PreparedStatement ps=c.prepareStatement(sql)){
            ps.setInt(1,s.getSchedule_id()); ps.setInt(2,s.getBus_id()); ps.setInt(3,s.getRoute_id());
            ps.setTime(4,s.getDeparture_time()); ps.setTime(5,s.getArrival_time()); ps.setString(6,s.getDays_of_week());
            ps.executeUpdate();
        }
    }
    public Schedule findById(int id) throws Exception {
        String sql="SELECT * FROM schedule WHERE schedule_id=?";
        try(Connection c=DBUtil.getConnection(); PreparedStatement ps=c.prepareStatement(sql)){ ps.setInt(1,id);
            try(ResultSet rs=ps.executeQuery()){ if(rs.next()){ Schedule s=new Schedule(); s.setSchedule_id(rs.getInt("schedule_id")); s.setBus_id(rs.getInt("bus_id")); s.setRoute_id(rs.getInt("route_id")); s.setDeparture_time(rs.getTime("departure_time")); s.setArrival_time(rs.getTime("arrival_time")); s.setDays_of_week(rs.getString("days_of_week")); return s; } } }
        return null;
    }
    public void update(Schedule s) throws Exception {
        String sql="UPDATE schedule SET bus_id=?,route_id=?,departure_time=?,arrival_time=?,days_of_week=? WHERE schedule_id=?";
        try(Connection c=DBUtil.getConnection(); PreparedStatement ps=c.prepareStatement(sql)){
            ps.setInt(1,s.getBus_id()); ps.setInt(2,s.getRoute_id()); ps.setTime(3,s.getDeparture_time()); ps.setTime(4,s.getArrival_time()); ps.setString(5,s.getDays_of_week()); ps.setInt(6,s.getSchedule_id()); ps.executeUpdate();
        }
    }
    public void delete(int id) throws Exception { try(Connection c=DBUtil.getConnection(); PreparedStatement ps=c.prepareStatement("DELETE FROM schedule WHERE schedule_id=?")){ps.setInt(1,id);ps.executeUpdate();} }
}
