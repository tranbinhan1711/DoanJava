/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

import java.sql.ResultSet;
import java.sql.SQLException;


/**
 *
 * @author HP
 */
public class Products {
    int id, id_category, quantity;
    String image, name;
    double price;
    boolean status;

    public Products(int id, int id_category, int quantity, String image, String name, double price, boolean status) {
        this.id = id;
        this.id_category = id_category;
        this.quantity = quantity;
        this.image = image;
        this.name = name;
        this.price = price;
        this.status = status;
    }
    public Products(ResultSet rs) throws SQLException{
        this.id = rs.getInt("id");
        this.id_category = rs.getInt("id_category");
        this.quantity = rs.getInt("quantity");
        this.image = rs.getString("image");
        this.name = rs.getString("name");
        this.price = rs.getDouble("price");
        this.status = rs.getBoolean("status");
    }

    public int getId() {
        return id;
    }

    public int getId_category() {
        return id_category;
    }

    public int getQuantity() {
        return quantity;
    }

    public String getImage() {
        return image;
    }

    public String getName() {
        return name;
    }

    public double getPrice() {
        return price;
    }

    public boolean isStatus() {
        return status;
    }
    
    public void setQuantity(int quantity) {
    this.quantity = quantity;
}

    
}
