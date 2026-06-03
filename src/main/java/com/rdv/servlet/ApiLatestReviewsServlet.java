package com.rdv.servlet;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.List;

import org.json.JSONArray;
import org.json.JSONObject;

import com.rdv.model.Avis;
import com.rdv.model.Medecin;
import com.rdv.service.AvisService;
import com.rdv.service.MedecinService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/api/latest-reviews")
public class ApiLatestReviewsServlet extends HttpServlet {
    
    private final AvisService avisService = new AvisService();
    private final MedecinService medecinService = new MedecinService();
    
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        
        resp.setContentType("application/json;charset=UTF-8");
        
        List<Medecin> medecins = medecinService.listerTous();
        List<ReviewDTO> allReviews = new ArrayList<>();
        
        for (Medecin m : medecins) {
            List<Avis> avis = avisService.getAvisPourMedecin(m.getIdmed());
            for (Avis a : avis) {
                ReviewDTO review = new ReviewDTO();
                review.id = a.getIdAvis();
                review.note = a.getNote();
                review.commentaire = a.getCommentaire();
                review.date = a.getDateAvisFormatee();
                review.patientNom = a.getPatient() != null ? a.getPatient().getNomPat() : "Patient";
                review.medecinNom = m.getNommed();
                allReviews.add(review);
            }
        }
        
        // Trier par date décroissante et prendre les 6 derniers
        Collections.sort(allReviews, (r1, r2) -> r2.date.compareTo(r1.date));
        List<ReviewDTO> latestReviews = allReviews.size() > 6 ? allReviews.subList(0, 6) : allReviews;
        
        JSONArray reviewsArray = new JSONArray();
        for (ReviewDTO r : latestReviews) {
            JSONObject obj = new JSONObject();
            obj.put("id", r.id);
            obj.put("note", r.note);
            obj.put("commentaire", r.commentaire);
            obj.put("date", r.date);
            obj.put("patientNom", r.patientNom);
            obj.put("medecinNom", r.medecinNom);
            reviewsArray.put(obj);
        }
        
        JSONObject response = new JSONObject();
        response.put("reviews", reviewsArray);
        
        PrintWriter out = resp.getWriter();
        out.write(response.toString());
    }
    
    private static class ReviewDTO {
        String id;
        int note;
        String commentaire;
        String date;
        String patientNom;
        String medecinNom;
    }
}