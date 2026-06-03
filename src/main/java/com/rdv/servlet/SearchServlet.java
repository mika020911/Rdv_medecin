package com.rdv.servlet;

import java.io.IOException;
import java.util.List;
import java.util.stream.Collectors;

import com.rdv.model.Medecin;
import com.rdv.service.MedecinService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

/**
 * Gère la recherche de médecins et l'affichage du profil public.
 * URL : /search
 *
 * GET  q=..            → recherche par nom, spécialité ou lieu
 * GET  specialite=..   → filtrer par spécialité
 * GET  profile         → afficher profil public d'un médecin
 * GET  (rien)          → afficher tous les médecins (sauf admin)
 */
@WebServlet("/search")
public class SearchServlet extends HttpServlet {

    private final MedecinService medecinService = new MedecinService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        req.setCharacterEncoding("UTF-8");

        String action = req.getParameter("action");
        
        // Affichage du profil public d'un médecin
        if ("profile".equals(action)) {
            afficherProfilPublic(req, resp);
            return;
        }

        String motCle = req.getParameter("q");
        String specialite = req.getParameter("specialite");

        List<Medecin> resultats;

        // Si une spécialité est sélectionnée, on filtre par spécialité
        if (specialite != null && !specialite.trim().isEmpty()) {
            resultats = medecinService.listerParSpecialite(specialite.trim());
            req.setAttribute("filtreSpecialite", specialite);
            req.setAttribute("motCle", motCle);
        } 
        // Sinon si un mot-clé est saisi, on recherche par nom, spécialité ou lieu
        else if (motCle != null && !motCle.trim().isEmpty()) {
            String searchTerm = motCle.trim().toLowerCase();
            
            // Récupérer tous les médecins
            List<Medecin> tousLesMedecins = medecinService.listerTous();
            
            // Filtrer par nom, spécialité ou lieu
            resultats = tousLesMedecins.stream()
                    .filter(m -> m.getNommed().toLowerCase().contains(searchTerm) ||
                                 m.getSpecialite().toLowerCase().contains(searchTerm) ||
                                 (m.getLieu() != null && m.getLieu().toLowerCase().contains(searchTerm)))
                    .collect(Collectors.toList());
            
            req.setAttribute("motCle", motCle);
        } 
        else {
            // Afficher tous les médecins
            resultats = medecinService.listerTous();
        }

        // Passer les résultats et les spécialités à la JSP
        req.setAttribute("resultats", resultats);
        req.setAttribute("specialites", medecinService.listerSpecialites());

        req.getRequestDispatcher("/views/medecin/search.jsp")
                .forward(req, resp);
    }
    
    /**
     * Affiche le profil public détaillé d'un médecin
     * Accessible par les patients (et tout le monde sans authentification)
     */
    private void afficherProfilPublic(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        
        String idMedecin = req.getParameter("id");
        
        if (idMedecin == null || idMedecin.isEmpty()) {
            resp.sendRedirect(req.getContextPath() + "/search");
            return;
        }
        
        Medecin medecin = medecinService.trouverParId(idMedecin);
        
        if (medecin == null) {
            resp.sendRedirect(req.getContextPath() + "/search?error=notfound");
            return;
        }
        
        req.setAttribute("medecin", medecin);
        req.getRequestDispatcher("/views/medecin/profile.jsp").forward(req, resp);
    }
}