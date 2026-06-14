package models;
public class Staff {
    private int staff_id;
    private String name;
    private String department_id;
    private String designation;
    private String phone;
    private String email;
    private java.sql.Date join_date;
    private String staff_pass;
    public int getStaff_id(){return staff_id;} public void setStaff_id(int i){staff_id=i;}
    public String getName(){return name;} public void setName(String s){name=s;}
    public String getDepartment_id(){return department_id;} public void setDepartment_id(String s){department_id=s;}
    public String getDesignation(){return designation;} public void setDesignation(String s){designation=s;}
    public String getPhone(){return phone;} public void setPhone(String s){phone=s;}
    public String getEmail(){return email;} public void setEmail(String s){email=s;}
    public java.sql.Date getJoin_date(){return join_date;} public void setJoin_date(java.sql.Date d){join_date=d;}
    public String getStaff_pass(){return staff_pass;} public void setStaff_pass(String s){staff_pass=s;}
}
