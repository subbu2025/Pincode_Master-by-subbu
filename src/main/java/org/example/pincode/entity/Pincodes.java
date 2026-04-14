package org.example.pincode.entity;

import jakarta.persistence.*;
import jakarta.validation.constraints.Max;
import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;


@Entity
public class Pincodes {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @NotNull(message = "Pincode is required")
    @Min(value = 100000, message = "Pincode must be 6 digits")
    @Max(value = 999999, message = "Pincode must be 6 digits")
    private Long pincode;

   
    @NotBlank(message = "City is required")
    @Size(min = 3, message = "City name minimum 3 characters")
    
    private String city;

    @NotBlank(message = "State is required")
    private String state;

    
    @Lob
    @Column(name = "image", columnDefinition = "LONGBLOB")
    private byte[] image;



    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public Long getPincode() {
        return pincode;
    }

    public void setPincode(Long pincode) {
        this.pincode = pincode;
    }

    @NotBlank(message = "Area name required")
    @Size(min = 3, message = "Area name minimum 3 characters")
   
    @Column(name="area_name")
    private String areaName;
    
    
    public void setAreaName(String areaname) {
        this.areaName = areaname;
    }
    
    
    public String getAreaName() {
        return areaName;
    }

   

    public String getCity() {
        return city;
    }

    public void setCity(String city) {
        this.city = city;
    }

    public String getState() {
        return state;
    }

    public void setState(String state) {
        this.state = state;
    }

    public byte[] getImage() {
        return image;
    }

    public void setImage(byte[] image) {
        this.image = image;
    }
}