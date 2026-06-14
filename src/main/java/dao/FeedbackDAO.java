package dao;
import utils.DBUtil; import models.Feedback; import java.sql.*; import java.util.*;
public class FeedbackDAO {
    public List<Feedback> listAll() throws Exception {
        List<Feedback> list=new ArrayList<>();
        String sql="SELECT * FROM feedback ORDER BY feedback_id DESC";
        try(Connection c=DBUtil.getConnection(); PreparedStatement ps=c.prepareStatement(sql); ResultSet rs=ps.executeQuery()){
            while(rs.next()){
                Feedback f=new Feedback();
                f.setFeedback_id(rs.getInt("feedback_id"));
                f.setBus_id((Integer)rs.getObject("bus_id"));
                f.setUser_type(rs.getString("user_type"));
                f.setUser_id(rs.getString("user_id"));
                f.setFeedback_date(rs.getDate("feedback_date"));
                f.setRating((Integer)rs.getObject("rating"));
                f.setComments(rs.getString("comments"));
                list.add(f);
            }
        }
        return list;
    }
    public void create(Feedback f) throws Exception {
        String sql="INSERT INTO feedback(feedback_id,bus_id,user_type,user_id,feedback_date,rating,comments) VALUES(?,?,?,?,?,?,?)";
        try(Connection c=DBUtil.getConnection(); PreparedStatement ps=c.prepareStatement(sql)){
            ps.setInt(1,f.getFeedback_id());
            if(f.getBus_id()!=null) ps.setInt(2,f.getBus_id()); else ps.setNull(2, Types.INTEGER);
            ps.setString(3,f.getUser_type()); ps.setString(4,f.getUser_id());
            ps.setDate(5,f.getFeedback_date());
            if(f.getRating()!=null) ps.setInt(6,f.getRating()); else ps.setNull(6, Types.INTEGER);
            ps.setString(7,f.getComments());
            ps.executeUpdate();
        }
    }
    public void delete(int id) throws Exception { try(Connection c=DBUtil.getConnection(); PreparedStatement ps=c.prepareStatement("DELETE FROM feedback WHERE feedback_id=?")){ps.setInt(1,id);ps.executeUpdate();} }
}
