/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller;

import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.util.ArrayList;
import java.util.List;
import model.Products;

/**
 *
 * @author HP
 */
@WebServlet(name = "CartServlet", urlPatterns = {"/cart"})
public class CartServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        if(request.getParameter("clear")!=null)request.getSession().setAttribute("cart", new ArrayList<>());
       request.getRequestDispatcher("./views/cart.jsp").include(request, response);
    }

    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        
        if ("checkout".equals(action)) {
            handleCheckout(request, response);
        } else {
            updateDelete(request, response);
        }
    }
    
    void handleCheckout(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        // Validate cart is not empty
        List<Products> cart = (List<Products>) request.getSession().getAttribute("cart");
        if (cart == null || cart.isEmpty()) {
            request.getRequestDispatcher("./views/cart.jsp").include(request, response);
            return;
        }
        
        // Get form data
        String cardholderName = request.getParameter("cardholderName");
        String cardNumber = request.getParameter("cardNumber");
        String expiration = request.getParameter("expiration");
        String cvv = request.getParameter("cvv");
        
        // Validate form data
        if (cardholderName == null || cardholderName.trim().isEmpty() ||
            cardNumber == null || cardNumber.trim().isEmpty() ||
            expiration == null || expiration.trim().isEmpty() ||
            cvv == null || cvv.trim().isEmpty()) {
            request.getRequestDispatcher("./views/cart.jsp").include(request, response);
            return;
        }
        
        // Clear cart after successful checkout
        request.getSession().setAttribute("cart", new ArrayList<>());
        
        // Set success message in session
        request.getSession().setAttribute("checkoutSuccess", "Đặt hàng thành công! Cảm ơn bạn đã mua sắm.");
        
        // Redirect to home
        response.sendRedirect("home");
    }
    
    void updateDelete(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException{
        String action = request.getParameter("action");
        int id_product = Integer.parseInt(request.getParameter("id_product"));
        switch (action) {
            case "update":
                doUpdate(request, id_product);break;
            case "delete":
                doDelete(request, id_product);break;
        }
        request.getRequestDispatcher("./views/cart.jsp").include(request, response);
    }
     
    void doUpdate(HttpServletRequest request, int id_product){
        List<Products>cart = (List<Products>)request.getSession().getAttribute("cart");
        int quantity = Integer.parseInt(request.getParameter("quantity"));
        for(Products pro: cart)
            if(pro.getId()==id_product && quantity>0){
                pro.setQuantity(quantity);break;
            }
        request.getSession().setAttribute("cart", cart);
    }
    void doDelete(HttpServletRequest request, int id_product){
        List<Products>cart = (List<Products>)request.getSession().getAttribute("cart");
        for(Products pro: cart)
            if(pro.getId()==id_product ){
                cart.remove(pro);break;
            }
        request.getSession().setAttribute("cart", cart);
    }

    
 
}
