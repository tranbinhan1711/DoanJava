/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package data.impl;

import data.dao.ProductDao;
import data.driver.MySQLDriver;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;

import model.Products;

/**
 *
 * @author HP
 */
public class ProductImpl implements ProductDao {
    Connection con = MySQLDriver.getConnection();
    @Override
    public List<Products> findAll() {
        List<Products> listProducts = new ArrayList<>();
        String str = "select * from products";
        try {
            PreparedStatement sttm = con.prepareStatement(str);
            ResultSet rs = sttm.executeQuery();
            while(rs.next()){
                int id = rs.getInt("id");
                int id_category = rs.getInt("id_category");
                int quantity = rs.getInt("quantity");
                String image = rs.getString("image");
                String name = rs.getString("name");
                double price = rs.getDouble("price");
                boolean status = rs.getBoolean("status");
                listProducts.add(new Products(id, id_category, quantity, image, name, price, status));
            }
        } catch (SQLException ex) {
            Logger.getLogger(ProductImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
        return listProducts;
    }
     @Override
    public List<Products> findByCategory(int id_category) {
        List<Products> listProducts = new ArrayList<>();
        String str = "select * from products where id_category = ?";
        try {
            PreparedStatement stm = con.prepareStatement(str);
            stm.setInt(1,id_category);
            ResultSet rs = stm.executeQuery();
            while(rs.next()){
                int id = rs.getInt("id");
                int quantity = rs.getInt("quantity");
                String image = rs.getString("image");
                String name = rs.getString("name");
                double price = rs.getDouble("price");
                boolean status = rs.getBoolean("status");
                listProducts.add(new Products(id, id_category, quantity, image, name, price, status));
            }
        } catch (SQLException ex) {
            Logger.getLogger(ProductImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
        return listProducts;
    }
    

    @Override
    public Products findProduct(int id_product) {
        String sql = "select * from products where id ="+id_product;
        try {
            PreparedStatement sttm = con.prepareStatement(sql);
            ResultSet rs = sttm.executeQuery();
            if(rs.next())return new Products(rs);
        } catch (SQLException ex){
            Logger.getLogger(ProductImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
        return null;
    }

    @Override
    public void insertProduct(int id_category, int quantity, String image, String name, double price, boolean status) {
        String sql = "INSERT INTO products (id_category, quantity, image, name, price, status) VALUES (?, ?, ?, ?, ?, ?)";
        try {
            PreparedStatement sttm = con.prepareStatement(sql);
            sttm.setInt(1, id_category);
            sttm.setInt(2, quantity);
            sttm.setString(3, image);
            sttm.setString(4, name);
            sttm.setDouble(5, price);
            sttm.setBoolean(6, status);
            int rowsAffected = sttm.executeUpdate();
            if (rowsAffected > 0) {
                Logger.getLogger(ProductImpl.class.getName()).log(Level.INFO, "Product inserted successfully: " + name);
            }
        } catch (SQLException ex) {
            Logger.getLogger(ProductImpl.class.getName()).log(Level.SEVERE, "Error inserting product: " + name, ex);
            throw new RuntimeException("Failed to insert product: " + ex.getMessage(), ex);
        }
    }

    @Override
    public void updateProduct(int id, int id_category, int quantity, String image, String name, double price, boolean status) {
        String sql = "UPDATE products SET id_category=?, quantity=?, image=?, name=?, price=?, status=? WHERE id=?";
        try {
            PreparedStatement sttm = con.prepareStatement(sql);
            sttm.setInt(1, id_category);
            sttm.setInt(2, quantity);
            sttm.setString(3, image);
            sttm.setString(4, name);
            sttm.setDouble(5, price);
            sttm.setBoolean(6, status);
            sttm.setInt(7, id);
            sttm.executeUpdate();
        } catch (SQLException ex) {
            Logger.getLogger(ProductImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
    }

    @Override
    public void deleteProduct(int id) {
        String sql = "DELETE FROM products WHERE id=?";
        try {
            PreparedStatement sttm = con.prepareStatement(sql);
            sttm.setInt(1, id);
            sttm.executeUpdate();
        } catch (SQLException ex) {
            Logger.getLogger(ProductImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
    }
    
    @Override
    public List<Products> searchProducts(String keyword, Integer categoryId, String priceFilter) {
        List<Products> listProducts = new ArrayList<>();
        StringBuilder sql = new StringBuilder("SELECT * FROM products WHERE 1=1");
        List<Object> params = new ArrayList<>();
        
        // Search by keyword (name)
        if (keyword != null && !keyword.trim().isEmpty()) {
            sql.append(" AND name LIKE ?");
            params.add("%" + keyword.trim() + "%");
        }
        
        // Filter by category
        if (categoryId != null && categoryId > 0) {
            sql.append(" AND id_category = ?");
            params.add(categoryId);
        }
        
        // Filter by price
        if (priceFilter != null && !priceFilter.isEmpty()) {
            switch (priceFilter) {
                case "under5m":
                    sql.append(" AND price < 5000000");
                    break;
                case "5m-10m":
                    sql.append(" AND price >= 5000000 AND price < 10000000");
                    break;
                case "10m-20m":
                    sql.append(" AND price >= 10000000 AND price < 20000000");
                    break;
                case "20m-50m":
                    sql.append(" AND price >= 20000000 AND price < 50000000");
                    break;
                case "over50m":
                    sql.append(" AND price >= 50000000");
                    break;
            }
        }
        
        // Only show active products
        sql.append(" AND status = 1");
        
        try {
            PreparedStatement sttm = con.prepareStatement(sql.toString());
            for (int i = 0; i < params.size(); i++) {
                sttm.setObject(i + 1, params.get(i));
            }
            ResultSet rs = sttm.executeQuery();
            while(rs.next()){
                int id = rs.getInt("id");
                int id_category = rs.getInt("id_category");
                int quantity = rs.getInt("quantity");
                String image = rs.getString("image");
                String name = rs.getString("name");
                double price = rs.getDouble("price");
                boolean status = rs.getBoolean("status");
                listProducts.add(new Products(id, id_category, quantity, image, name, price, status));
            }
        } catch (SQLException ex) {
            Logger.getLogger(ProductImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
        return listProducts;
    }
    
}
