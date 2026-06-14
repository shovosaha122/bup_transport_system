package models;
import java.sql.Date;
public class Feedback {
    private int feedback_id;
    private Integer bus_id;
    private String user_type;
    private String user_id;
    private Date feedback_date;
    private Integer rating;
    private String comments;
    public int getFeedback_id(){return feedback_id;} public void setFeedback_id(int i){feedback_id=i;}
    public Integer getBus_id(){return bus_id;} public void setBus_id(Integer i){bus_id=i;}
    public String getUser_type(){return user_type;} public void setUser_type(String s){user_type=s;}
    public String getUser_id(){return user_id;} public void setUser_id(String s){user_id=s;}
    public Date getFeedback_date(){return feedback_date;} public void setFeedback_date(Date d){feedback_date=d;}
    public Integer getRating(){return rating;} public void setRating(Integer r){rating=r;}
    public String getComments(){return comments;} public void setComments(String s){comments=s;}
}
