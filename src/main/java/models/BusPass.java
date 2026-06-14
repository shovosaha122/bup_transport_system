package models;
import java.sql.Date;
public class BusPass {
    
    private int pass_id;
    private String pass_type;
    private Date issue_date;
    private Date expiry_date;
    
    // *** FIX APPLIED HERE: Changed from String to Integer ***
    private Integer student_id;
    
    private Integer staff_id;
    private Integer faculty_id;
    
    // Getters and Setters
    
    public int getPass_id(){
        return pass_id;
    } 
    public void setPass_id(int i){
        pass_id = i;
    }
    
    public String getPass_type(){
        return pass_type;
    } 
    public void setPass_type(String s){
        pass_type = s;
    }
    
    public Date getIssue_date(){
        return issue_date;
    } 
    public void setIssue_date(Date d){
        issue_date = d;
    }
    
    public Date getExpiry_date(){
        return expiry_date;
    } 
    public void setExpiry_date(Date d){
        expiry_date = d;
    }
    
    // *** FIX APPLIED HERE: Getter/Setter updated to Integer ***
    public Integer getStudent_id(){
        return student_id;
    } 
    public void setStudent_id(Integer i){
        student_id = i;
    }
    
    public Integer getStaff_id(){
        return staff_id;
    } 
    public void setStaff_id(Integer i){
        staff_id = i;
    }
    
    public Integer getFaculty_id(){
        return faculty_id;
    } 
    public void setFaculty_id(Integer i){
        faculty_id = i;
    }
}