/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller;

import data.dao.Database;
import data.utils.API;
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
 * @author Drod2
 */
@WebServlet(name = "RegisterServlet", urlPatterns = {"/register"})
public class RegisterServlet extends HttpServlet {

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
            out.println("<title>Servlet RegisterServlet</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet RegisterServlet at " + request.getContextPath() + "</h1>");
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
        // Only clear errors if this is a fresh page load (not a redirect with errors)
        // Errors will be cleared after being displayed once
        request.getRequestDispatcher("./views/register.jsp").forward(request, response);
    }

    /** 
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

    // Clear previous errors
    request.getSession().removeAttribute("err_email");
    request.getSession().removeAttribute("err_phone");
    request.getSession().removeAttribute("err_repassword");
    request.getSession().removeAttribute("err_password");
    request.getSession().removeAttribute("exist_user");

    // Get parameters
    String name = request.getParameter("name");
    String email = request.getParameter("email");
    String phone = request.getParameter("phone");
    String password = request.getParameter("password");
    String repassword = request.getParameter("repassword");

    String Email_Regex = "^[\\w-\\+]+(\\.[\\w]+)*@[\\w-]+(\\.[\\w]+)*(\\.[a-z]{2,})$";
    String Phone_Regex = "^\\d{10}$";
    boolean err = false;

    // Validate name
    if (name == null || name.trim().isEmpty()) {
        request.getSession().setAttribute("err_name", "Name is required!");
        err = true;
    }

    // Validate email
    if (email == null || email.trim().isEmpty()) {
        request.getSession().setAttribute("err_email", "Email is required!");
        err = true;
    } else if (!email.matches(Email_Regex)) {
        request.getSession().setAttribute("err_email", "Email is invalid!");
        err = true;
    }

    // Validate phone
    if (phone == null || phone.trim().isEmpty()) {
        request.getSession().setAttribute("err_phone", "Phone is required!");
        err = true;
    } else if (!phone.matches(Phone_Regex)) {
        request.getSession().setAttribute("err_phone", "Phone must have 10 digits!");
        err = true;
    }

    // Validate password
    if (password == null || password.trim().isEmpty()) {
        request.getSession().setAttribute("err_password", "Password is required!");
        err = true;
    } else if (password.length() < 6) {
        request.getSession().setAttribute("err_password", "Password must be at least 6 characters!");
        err = true;
    }

    // Validate repassword
    if (repassword == null || repassword.trim().isEmpty()) {
        request.getSession().setAttribute("err_repassword", "Please confirm your password!");
        err = true;
    } else if (!repassword.equals(password)) {
        request.getSession().setAttribute("err_repassword", "Password doesn't match!");
        err = true;
    }

    if (err) {
        response.sendRedirect("register");
        return;
    }

    // Check existing email
    if (Database.getUserDao().findUser(email) != null) {
        request.getSession().setAttribute("exist_user", "Email already exists!");
        response.sendRedirect("register");
        return;
    }

    // Check existing phone
    if (Database.getUserDao().findUser(phone) != null) {
        request.getSession().setAttribute("exist_user", "Phone number already exists!");
        response.sendRedirect("register");
        return;
    }

    // Now safe to insert
    try {
        String hashed = API.getMd5(password);
        Database.getUserDao().insertUser(name, email, phone, hashed );

        User user = Database.getUserDao().findUser(email);
        request.getSession().setAttribute("user", user);

        request.getSession().setAttribute("register_success", "Registration successful!");
        response.sendRedirect("home");
        return;

    } catch (Exception e) {
        request.getSession().setAttribute("exist_user", "Registration failed. Please try again.");
        response.sendRedirect("register");
        return;
    }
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

}