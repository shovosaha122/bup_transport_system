package models;
public class Route {
    private int route_id;
    private String route_name;
    private String start_location;
    private String end_location;
    private java.math.BigDecimal distance_km;
    private Integer estimated_duration_min;
    private String description;
    public int getRoute_id(){return route_id;} public void setRoute_id(int i){route_id=i;}
    public String getRoute_name(){return route_name;} public void setRoute_name(String s){route_name=s;}
    public String getStart_location(){return start_location;} public void setStart_location(String s){start_location=s;}
    public String getEnd_location(){return end_location;} public void setEnd_location(String s){end_location=s;}
    public java.math.BigDecimal getDistance_km(){return distance_km;} public void setDistance_km(java.math.BigDecimal d){distance_km=d;}
    public Integer getEstimated_duration_min(){return estimated_duration_min;} public void setEstimated_duration_min(Integer e){estimated_duration_min=e;}
    public String getDescription(){return description;} public void setDescription(String d){description=d;}
}
