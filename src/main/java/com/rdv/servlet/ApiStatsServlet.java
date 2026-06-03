package com.rdv.servlet;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;

import org.json.JSONObject;

import com.rdv.model.Medecin;
import com.rdv.service.AvisService;
import com.rdv.service.MedecinService;
import com.rdv.service.PatientService;
import com.rdv.service.RdvService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/api/stats")
public class ApiStatsServlet extends HttpServlet {
    
    private final MedecinService medecinService = new MedecinService();
    private final PatientService patientService = new PatientService();
    private final RdvService rdvService = new RdvService();
    private final AvisService avisService = new AvisService();
    
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        
        resp.setContentType("application/json;charset=UTF-8");
        
        List<Medecin> medecins = medecinService.listerTous();
        long totalMedecins = medecins.stream()
                .filter(m -> !"admin@rdv.com".equals(m.getEmail()))
                .count();
        
        int totalPatients = patientService.listerTous().size();
        int totalRdvs = rdvService.listerTous().size();
        
        double totalNotes = 0;
        int totalAvis = 0;
        for (Medecin m : medecins) {
            double note = avisService.getNoteMoyenne(m.getIdmed());
            if (note > 0) {
                totalNotes += note;
                totalAvis++;
            }
        }
        double noteMoyenne = totalAvis > 0 ? totalNotes / totalAvis : 0;
        
        JSONObject json = new JSONObject();
        json.put("totalMedecins", totalMedecins);
        json.put("totalPatients", totalPatients);
        json.put("totalRdvs", totalRdvs);
        json.put("noteMoyenne", Math.round(noteMoyenne * 10) / 10.0);
        
        PrintWriter out = resp.getWriter();
        out.write(json.toString());
    }
}