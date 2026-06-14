package models;
public class Student {
    private String student_id;
    private String name;
    private String department_id;
    private String email;
    private String phone;
    private int admission_year;
    private String student_pass;
    public String getStudent_id(){return student_id;} public void setStudent_id(String s){student_id=s;}
    public String getName(){return name;} public void setName(String s){name=s;}
    public String getDepartment_id(){return department_id;} public void setDepartment_id(String s){department_id=s;}
    public String getEmail(){return email;} public void setEmail(String s){email=s;}
    public String getPhone(){return phone;} public void setPhone(String s){phone=s;}
    public int getAdmission_year(){return admission_year;} public void setAdmission_year(int y){admission_year=y;}
    public String getStudent_pass(){return student_pass;} public void setStudent_pass(String s){student_pass=s;}
}
