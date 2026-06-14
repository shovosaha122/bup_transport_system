package models;
import java.sql.Date;
public class Maintenance {
    private int maintenance_id;
    private Date maintenance_date;
    private int bus_id;
    private String maintenance_type;
    private java.math.BigDecimal cost;
    private String description;
    private Date next_maintenance;
    public int getMaintenance_id(){return maintenance_id;} public void setMaintenance_id(int i){maintenance_id=i;}
    public Date getMaintenance_date(){return maintenance_date;} public void setMaintenance_date(Date d){maintenance_date=d;}
    public int getBus_id(){return bus_id;} public void setBus_id(int b){bus_id=b;}
    public String getMaintenance_type(){return maintenance_type;} public void setMaintenance_type(String s){maintenance_type=s;}
    public java.math.BigDecimal getCost(){return cost;} public void setCost(java.math.BigDecimal c){cost=c;}
    public String getDescription(){return description;} public void setDescription(String d){description=d;}
    public Date getNext_maintenance(){return next_maintenance;} public void setNext_maintenance(Date d){next_maintenance=d;}
}

