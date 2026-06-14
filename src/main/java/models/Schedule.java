package models;
import java.sql.Time;
public class Schedule {
    private int schedule_id;
    private int bus_id;
    private int route_id;
    private Time departure_time;
    private Time arrival_time;
    private String days_of_week;
    // getters/setters
    public int getSchedule_id(){return schedule_id;} public void setSchedule_id(int i){schedule_id=i;}
    public int getBus_id(){return bus_id;} public void setBus_id(int b){bus_id=b;}
    public int getRoute_id(){return route_id;} public void setRoute_id(int r){route_id=r;}
    public Time getDeparture_time(){return departure_time;} public void setDeparture_time(Time t){departure_time=t;}
    public Time getArrival_time(){return arrival_time;} public void setArrival_time(Time t){arrival_time=t;}
    public String getDays_of_week(){return days_of_week;} public void setDays_of_week(String d){days_of_week=d;}
}
