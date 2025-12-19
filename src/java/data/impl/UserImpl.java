/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package data.impl;

import data.dao.UserDao;
import data.driver.MySQLDriver;
import data.utils.API;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.logging.Level;
import java.util.logging.Logger;
import model.User;

public class UserImpl implements UserDao {

    @Override
    public User findUser(String emailphone, String password) {
        Connection con = MySQLDriver.getConnection();
        String s;
        if (emailphone.contains("@")) {
            s = "select * from users where email='" + emailphone + "' and password='" + API.getMd5(password) + "'";
        } else {
            s = "select * from users where phone='" + emailphone + "' and password='" + API.getMd5(password) + "'";
        }
        try {
            PreparedStatement sttm = con.prepareStatement(s);
            ResultSet rs = sttm.executeQuery();
            if (rs.next()) {
                return new User(rs);
            }
        } catch (SQLException ex) {
            Logger.getLogger(UserImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
        return null;
    }

    @Override
    public User findUser(String emailphone) {
        Connection con = MySQLDriver.getConnection();
        String s;
        if (emailphone.contains("@")) {
            s = "select * from users where email='" + emailphone + "'";
        } else {
            s = "select * from users where phone='" + emailphone + "'";
        }
        try {
            PreparedStatement sttm = con.prepareStatement(s);
            ResultSet rs = sttm.executeQuery();
            if (rs.next()) {
                return new User(rs);
            }
        } catch (SQLException ex) {
            Logger.getLogger(UserImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
        return null;
    }

    @Override
    public void insertUser(String name, String email, String phone, String password) {
        String sql = "insert into users(name, email, phone, password, role) values (?, ?, ?, ?, 'user')";

        try (Connection con = MySQLDriver.getConnection(); PreparedStatement sttm = con.prepareStatement(sql)) {

            sttm.setString(1, name);
            sttm.setString(2, email);
            sttm.setString(3, phone);
            sttm.setString(4, password);

            sttm.executeUpdate();

        } catch (SQLException e) {
            Logger.getLogger(UserImpl.class.getName()).log(Level.SEVERE, "Error inserting user", e);
            throw new RuntimeException("Failed to insert user", e);
        }
    }
}