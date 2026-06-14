package models;
import java.sql.Date;
public class Driver {
    private int driver_id;
    private String name;
    private String phone;
    private String email;
    private Date join_date;
    private String license_number;
    private Date expiry_date;
    public int getDriver_id(){return driver_id;} public void setDriver_id(int id){driver_id=id;}
    public String getName(){return name;} public void setName(String s){name=s;}
    public String getPhone(){return phone;} public void setPhone(String p){phone=p;}
    public String getEmail(){return email;} public void setEmail(String e){email=e;}
    public Date getJoin_date(){return join_date;} public void setJoin_date(Date d){join_date=d;}
    public String getLicense_number(){return license_number;} public void setLicense_number(String l){license_number=l;}
    public Date getExpiry_date(){return expiry_date;} public void setExpiry_date(Date d){expiry_date=d;}
}
