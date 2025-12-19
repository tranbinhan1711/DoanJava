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
import model.User;




/**
 *
 * @author HP
 */
@WebServlet(name = "LoginServlet", urlPatterns = {"/login"})
public class LoginServlet extends HttpServlet {


    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
       request.getRequestDispatcher("./views/login.jsp").include(request, response);
    }

    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
       String emailphone = request.getParameter("emailphone");
       String password = request.getParameter("password");
       User user = Database.getUserDao().findUser(emailphone, password);
       if(user == null) {
           request.getSession().setAttribute("error_login", "Your infomation is incorrect!");
           response.sendRedirect("login");
       } else {
           request.getSession().setAttribute("user", user);
           request.getSession().removeAttribute("error_login");
           if(user.getRole().equals("admin")) {
               response.sendRedirect("admin");
           } else {
               response.sendRedirect("home");
           }
       }
    }

   

}
