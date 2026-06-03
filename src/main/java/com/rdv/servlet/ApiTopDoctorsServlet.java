package com.rdv.servlet;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;

import org.json.JSONArray;
import org.json.JSONObject;

import com.rdv.model.Medecin;
import com.rdv.service.AvisService;
import com.rdv.service.MedecinService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/api/top-doctors")
public class ApiTopDoctorsServlet extends HttpServlet {
    
    private final MedecinService medecinService = new MedecinService();
    private final AvisService avisService = new AvisService();
    
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        
        resp.setContentType("application/json;charset=UTF-8");
        
        List<Medecin> top5 = medecinService.top5PlusConsultes();
        
        JSONArray doctorsArray = new JSONArray();
        for (Medecin m : top5) {
            JSONObject obj = new JSONObject();
            obj.put("id", m.getIdmed());
            obj.put("nom", m.getNommed());
            obj.put("specialite", m.getSpecialite());
            obj.put("lieu", m.getLieu());
            obj.put("tauxHoraire", m.getTauxHoraire());
            obj.put("photo", m.getPhotoProfile() != null ? m.getPhotoProfile() : "");
            obj.put("noteMoyenne", avisService.getNoteMoyenne(m.getIdmed()));
            obj.put("nbAvis", avisService.getNombreAvis(m.getIdmed()));
            doctorsArray.put(obj);
        }
        
        JSONObject response = new JSONObject();
        response.put("doctors", doctorsArray);
        
        PrintWriter out = resp.getWriter();
        out.write(response.toString());
    }
}