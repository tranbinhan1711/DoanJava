/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller;

import data.dao.Database;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.util.ArrayList;
import java.util.List;
import model.Category;
import model.Products;

/**
 *
 * @author HP
 */
@WebServlet(name = "HomeServlet", urlPatterns = {"/home"})
public class HomeServlet extends HttpServlet {

    /**
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code>
     * methods.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            /* TODO output your page here. You may use following sample code. */
            out.println("<!DOCTYPE html>");
            out.println("<html>");
            out.println("<head>");
            out.println("<title>Servlet HomeServlet</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet HomeServlet at " + request.getContextPath() + "</h1>");
            out.println("</body>");
            out.println("</html>");
        }
    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
protected void doGet(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {

    // Lấy toàn bộ category để hiển thị dropdown
    List<Category> listCategory = Database.getCategoryDao().findAll();
    request.setAttribute("listCategory", listCategory);

    // Lấy parameters
    String idCate = request.getParameter("id_category");
    String searchKeyword = request.getParameter("search");

    // Nếu có search theo tên
    if (searchKeyword != null && !searchKeyword.trim().isEmpty()) {
        // Search theo tên sản phẩm
        List<Products> searchResults = Database.getProductsDao().searchProducts(
            searchKeyword.trim(), 
            null, 
            null
        );
        request.setAttribute("listProduct", searchResults);
        request.setAttribute("id_category", null);
        addProductToCart(request);
        
    } else if (idCate != null && !idCate.isEmpty()) {
        // Nếu có chọn category
        try {
            int cid = Integer.parseInt(idCate);

            // Lấy category hiện tại
            Category selectedCategory = Database.getCategoryDao().findById(cid);
            request.setAttribute("selectedCategory", selectedCategory);

            // Lọc sản phẩm theo category
            List<Products> filteredProduct = Database.getProductsDao().findByCategory(cid);
            request.setAttribute("listProduct", filteredProduct);
            addProductToCart(request);

            // Gửi id category xuống JSP (để body.jsp dùng)
            request.setAttribute("id_category", cid);

        } catch (Exception e) {
            e.printStackTrace();
        }

    } else {
        // Trường hợp không có search và category → gửi listProduct mặc định
        List<Products> listProduct = Database.getProductsDao().findAll();
        request.setAttribute("listProduct", listProduct);
        request.setAttribute("id_category", null);
    }

    request.getRequestDispatcher("./views/home.jsp").forward(request, response);
}


    /**SS
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>
    
    void addProductToCart(HttpServletRequest request){
        int id_product;
        try{
            id_product = Integer.parseInt(request.getParameter("id_product"));
        }catch(Exception e) {
            id_product=0;
        }
        List<Products> cart = (List<Products>)request.getSession().getAttribute("cart");
        if(cart==null)cart = new ArrayList<>();
        if(id_product>0){
            Products product = Database.getProductsDao().findProduct(id_product);
            boolean isProductInCart=false;
            for(Products pro: cart)
                if(pro.getId()==id_product){
                    pro.setQuantity(pro.getQuantity()+1);
                    isProductInCart=true;
                }
            if(!isProductInCart){
                // Set quantity = 1 khi thêm mới vào cart (không dùng quantity từ database)
                product.setQuantity(1);
                cart.add(product);
            }
        }
        request.getSession().setAttribute("cart", cart);
    }

}
