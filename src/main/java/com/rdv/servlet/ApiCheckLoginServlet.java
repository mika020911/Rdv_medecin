package com.rdv.servlet;

import java.io.IOException;
import java.io.PrintWriter;

import org.json.JSONObject;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/api/check-login")
public class ApiCheckLoginServlet extends HttpServlet {
    
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        
        resp.setContentType("application/json;charset=UTF-8");
        
        HttpSession session = req.getSession(false);
        boolean loggedIn = (session != null && session.getAttribute("utilisateur") != null);
        
        JSONObject json = new JSONObject();
        json.put("loggedIn", loggedIn);
        
        if (loggedIn) {
            json.put("role", session.getAttribute("role"));
            json.put("idUtilisateur", session.getAttribute("idUtilisateur"));
        }
        
        PrintWriter out = resp.getWriter();
        out.write(json.toString());
    }
}