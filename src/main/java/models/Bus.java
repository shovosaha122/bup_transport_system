package models;

public class Bus {
    private int bus_id;
    private String bus_number;
    private int capacity;
    private String model;
    private String license_plate;
    private java.sql.Date purchase_date;
    private String status;

    // getters & setters
    public int getBus_id(){return bus_id;}
    public void setBus_id(int id){this.bus_id=id;}
    public String getBus_number(){return bus_number;}
    public void setBus_number(String s){this.bus_number=s;}
    public int getCapacity(){return capacity;}
    public void setCapacity(int c){this.capacity=c;}
    public String getModel(){return model;}
    public void setModel(String m){this.model=m;}
    public String getLicense_plate(){return license_plate;}
    public void setLicense_plate(String l){this.license_plate=l;}
    public java.sql.Date getPurchase_date(){return purchase_date;}
    public void setPurchase_date(java.sql.Date d){this.purchase_date=d;}
    public String getStatus(){return status;}
    public void setStatus(String s){this.status=s;}
}
