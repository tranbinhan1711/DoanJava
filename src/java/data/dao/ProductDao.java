/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Interface.java to edit this template
 */
package data.dao;

import java.util.List;
import model.Products;

/**
 *
 * @author HP
 */
public interface ProductDao {
    public List<Products> findAll();
    public Products findProduct(int id_product);
    public List<Products> findByCategory(int id_category);
    public List<Products> searchProducts(String keyword, Integer categoryId, String priceFilter);
    public void insertProduct(int id_category, int quantity, String image, String name, double price, boolean status);
    public void updateProduct(int id, int id_category, int quantity, String image, String name, double price, boolean status);
    public void deleteProduct(int id);
}
