package models;

public class Admin {
    private int admin_id;
    private String admin_name;
    private String admin_pass;
    private String email;
    private String phone;

    public Admin() {}

    public Admin(int admin_id, String admin_name, String admin_pass, String email, String phone) {
        this.admin_id = admin_id;
        this.admin_name = admin_name;
        this.admin_pass = admin_pass;
        this.email = email;
        this.phone = phone;
    }

    public int getAdmin_id() {
        return admin_id;
    }

    public void setAdmin_id(int admin_id) {
        this.admin_id = admin_id;
    }

    public String getAdmin_name() {
        return admin_name;
    }

    public void setAdmin_name(String admin_name) {
        this.admin_name = admin_name;
    }

    public String getAdmin_pass() {
        return admin_pass;
    }

    public void setAdmin_pass(String admin_pass) {
        this.admin_pass = admin_pass;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getPhone() {
        return phone;
    }

    public void setPhone(String phone) {
        this.phone = phone;
    }
}
