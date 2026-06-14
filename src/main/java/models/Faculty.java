package models;
public class Faculty {
    private int faculty_id;
    private String name;
    private String department_id;
    private String designation;
    private String email;
    private String phone;
    private String faculty_pass;
    public int getFaculty_id(){return faculty_id;} public void setFaculty_id(int i){faculty_id=i;}
    public String getName(){return name;} public void setName(String s){name=s;}
    public String getDepartment_id(){return department_id;} public void setDepartment_id(String s){department_id=s;}
    public String getDesignation(){return designation;} public void setDesignation(String s){designation=s;}
    public String getEmail(){return email;} public void setEmail(String s){email=s;}
    public String getPhone(){return phone;} public void setPhone(String s){phone=s;}
    public String getFaculty_pass(){return faculty_pass;} public void setFaculty_pass(String s){faculty_pass=s;}
}

