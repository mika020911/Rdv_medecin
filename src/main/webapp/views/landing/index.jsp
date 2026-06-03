<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>RDV Medical - Prenez rendez-vous avec les meilleurs médecins</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #f5f7fb;
            color: #1a1a2e;
        }

        /* ===== HEADER ===== */
        .main-header {
            background: linear-gradient(135deg, #1a73e8 0%, #0d47a1 100%);
            color: white;
            padding: 20px 40px;
            position: sticky;
            top: 0;
            z-index: 1000;
            box-shadow: 0 4px 20px rgba(0,0,0,0.1);
        }

        .header-container {
            max-width: 1400px;
            margin: 0 auto;
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 20px;
        }

        .logo h1 {
            font-size: 28px;
            font-weight: 700;
        }

        .logo p {
            font-size: 12px;
            opacity: 0.85;
        }

        .nav-links {
            display: flex;
            gap: 25px;
            align-items: center;
        }

        .nav-links a {
            color: white;
            text-decoration: none;
            font-weight: 500;
            transition: opacity 0.2s;
        }

        .nav-links a:hover {
            opacity: 0.8;
        }

        .btn-login {
            background: rgba(255,255,255,0.2);
            padding: 10px 24px;
            border-radius: 30px;
            border: none;
            cursor: pointer;
            color: white;
            font-weight: 500;
        }

        .btn-login:hover {
            background: rgba(255,255,255,0.3);
        }

        .btn-register {
            background: #fbbc04;
            color: #1a1a2e !important;
            padding: 10px 24px;
            border-radius: 30px;
            border: none;
            cursor: pointer;
            font-weight: 500;
        }

        .btn-register:hover {
            background: #e6a800;
        }

        /* ===== HERO SECTION ===== */
        .hero {
            background: linear-gradient(135deg, #1a73e8 0%, #0d47a1 100%);
            color: white;
            padding: 60px 40px 80px;
            text-align: center;
            position: relative;
            overflow: hidden;
        }

        .hero::before {
            content: '';
            position: absolute;
            top: -50%;
            right: -10%;
            width: 400px;
            height: 400px;
            background: rgba(255,255,255,0.05);
            border-radius: 50%;
        }

        .hero::after {
            content: '';
            position: absolute;
            bottom: -30%;
            left: -5%;
            width: 300px;
            height: 300px;
            background: rgba(255,255,255,0.03);
            border-radius: 50%;
        }

        .hero-content {
            max-width: 800px;
            margin: 0 auto;
            position: relative;
            z-index: 1;
        }

        .hero h1 {
            font-size: 48px;
            margin-bottom: 20px;
        }

        .hero p {
            font-size: 18px;
            margin-bottom: 30px;
            opacity: 0.9;
        }

        .search-box {
            background: white;
            border-radius: 60px;
            padding: 8px;
            display: flex;
            max-width: 600px;
            margin: 0 auto;
            box-shadow: 0 10px 30px rgba(0,0,0,0.2);
        }

        .search-box input {
            flex: 1;
            padding: 18px 24px;
            border: none;
            border-radius: 60px;
            font-size: 16px;
            outline: none;
        }

        .search-box button {
            background: #1a73e8;
            border: none;
            padding: 0 32px;
            border-radius: 60px;
            color: white;
            font-weight: 600;
            cursor: pointer;
            transition: background 0.2s;
        }

        .search-box button:hover {
            background: #0d47a1;
        }

        /* ===== STATISTIQUES ===== */
        .stats-section {
            max-width: 1200px;
            margin: -40px auto 60px;
            padding: 0 20px;
            position: relative;
            z-index: 2;
        }

        .stats-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 25px;
            background: white;
            border-radius: 20px;
            padding: 30px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
        }

        .stat-card {
            text-align: center;
            padding: 20px;
        }

        .stat-card i {
            font-size: 40px;
            color: #1a73e8;
            margin-bottom: 15px;
        }

        .stat-number {
            font-size: 32px;
            font-weight: bold;
            color: #1a73e8;
        }

        .stat-label {
            color: #666;
            margin-top: 8px;
        }

        /* ===== SECTION MÉDECINS EN VEDETTE ===== */
        .featured-section {
            max-width: 1200px;
            margin: 0 auto 60px;
            padding: 0 20px;
        }

        .section-title {
            font-size: 32px;
            text-align: center;
            margin-bottom: 40px;
            color: #1a1a2e;
        }

        .section-title span {
            color: #1a73e8;
        }

        .doctors-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
            gap: 25px;
        }

        .doctor-card {
            background: white;
            border-radius: 16px;
            overflow: hidden;
            box-shadow: 0 4px 15px rgba(0,0,0,0.08);
            transition: transform 0.3s, box-shadow 0.3s;
            cursor: pointer;
        }

        .doctor-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 30px rgba(0,0,0,0.15);
        }

        .doctor-img {
            height: 180px;
            background: linear-gradient(135deg, #1a73e8, #0d47a1);
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 60px;
            overflow: hidden;
        }

        .doctor-img img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        .doctor-info {
            padding: 20px;
        }

        .doctor-name {
            font-size: 18px;
            font-weight: 600;
            color: #1a73e8;
            margin-bottom: 5px;
        }

        .doctor-specialty {
            color: #34a853;
            font-size: 14px;
            margin-bottom: 10px;
        }

        .doctor-location {
            color: #666;
            font-size: 13px;
            margin-bottom: 15px;
        }

        .doctor-rating {
            display: flex;
            align-items: center;
            gap: 5px;
            margin-bottom: 15px;
            flex-wrap: wrap;
        }

        .stars {
            color: #fbbc04;
        }

        .btn-rdv {
            background: #1a73e8;
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: 30px;
            width: 100%;
            cursor: pointer;
            font-weight: 600;
            transition: background 0.2s;
        }

        .btn-rdv:hover {
            background: #0d47a1;
        }

        /* ===== DERNIERS AVIS ===== */
        .reviews-section {
            background: #f0f4f8;
            padding: 60px 20px;
        }

        .reviews-container {
            max-width: 1200px;
            margin: 0 auto;
        }

        .reviews-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(320px, 1fr));
            gap: 25px;
            margin-top: 40px;
        }

        .review-card {
            background: white;
            border-radius: 16px;
            padding: 20px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.05);
            transition: transform 0.2s;
        }

        .review-card:hover {
            transform: translateY(-3px);
        }

        .review-header {
            display: flex;
            align-items: center;
            gap: 15px;
            margin-bottom: 15px;
        }

        .review-avatar {
            width: 50px;
            height: 50px;
            background: linear-gradient(135deg, #1a73e8, #0d47a1);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-weight: bold;
            font-size: 18px;
        }

        .review-patient {
            font-weight: 600;
        }

        .review-date {
            font-size: 11px;
            color: #999;
        }

        .review-stars {
            color: #fbbc04;
            margin-bottom: 10px;
        }

        .review-text {
            color: #555;
            line-height: 1.5;
        }

        /* ===== CTA ===== */
        .cta-section {
            background: linear-gradient(135deg, #1a73e8, #0d47a1);
            color: white;
            text-align: center;
            padding: 60px 20px;
        }

        .cta-section h2 {
            font-size: 32px;
            margin-bottom: 15px;
        }

        .cta-section p {
            margin-bottom: 30px;
            opacity: 0.9;
        }

        .btn-cta {
            background: white;
            color: #1a73e8;
            padding: 15px 40px;
            border-radius: 50px;
            text-decoration: none;
            font-weight: 600;
            font-size: 16px;
            transition: transform 0.2s;
            display: inline-block;
        }

        .btn-cta:hover {
            transform: translateY(-3px);
            box-shadow: 0 10px 20px rgba(0,0,0,0.2);
        }

        /* ===== MODAL AVEC IFRAME ===== */
        .iframe-modal {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0,0,0,0.85);
            z-index: 3000;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .iframe-modal-content {
            background: white;
            border-radius: 24px;
            width: 95%;
            max-width: 1300px;
            height: auto;
            max-height: 95vh;
            overflow: hidden;
            animation: fadeInUp 0.3s ease;
            box-shadow: 0 20px 40px rgba(0,0,0,0.3);
        }

        .iframe-modal-header {
            padding: 20px 30px;
            background: linear-gradient(135deg, #1a73e8, #0d47a1);
            color: white;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .iframe-modal-header h3 {
            margin: 0;
            font-size: 22px;
        }

        .iframe-modal-close {
            font-size: 32px;
            font-weight: bold;
            cursor: pointer;
            transition: transform 0.2s;
        }

        .iframe-modal-close:hover {
            transform: scale(1.1);
        }

        .iframe-modal-body {
            padding: 0;
            height: auto;
            min-height: 600px;
            max-height: 85vh;
            overflow-y: auto;
        }

        .iframe-modal-body iframe {
            width: 100%;
            height: 750px;
            border: none;
        }

        @keyframes fadeInUp {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        /* ===== FOOTER ===== */
        .footer {
            background: #1a1a2e;
            color: #aaa;
            padding: 40px 20px;
            text-align: center;
        }

        .footer p {
            margin-top: 20px;
            font-size: 12px;
        }

        @media (max-width: 768px) {
            .hero h1 { font-size: 32px; }
            .stats-grid { grid-template-columns: repeat(2, 1fr); }
            .search-box { flex-direction: column; border-radius: 20px; }
            .search-box button { padding: 15px; border-radius: 30px; margin-top: 10px; }
            .nav-links { display: none; }
            .iframe-modal-body iframe { height: 600px; }
        }
    </style>
</head>
<body>

<!-- HEADER -->
<header class="main-header">
    <div class="header-container">
        <div class="logo">
            <h1><i class="fas fa-stethoscope"></i> RDV Medical</h1>
            <p>Plateforme de rendez-vous médicaux</p>
        </div>
        <div class="nav-links">
            <a href="#accueil">Accueil</a>
            <a href="#medecins">Médecins</a>
            <a href="#avis">Avis</a>
            <button onclick="openLoginModal()" class="btn-login">Connexion</button>
            <button onclick="openRegisterModal()" class="btn-register">Inscription</button>
        </div>
    </div>
</header>

<!-- HERO SECTION -->
<section class="hero" id="accueil">
    <div class="hero-content">
        <h1>Prenez rendez-vous avec les meilleurs médecins</h1>
        <p>Plus de 10 000 consultations facilitées. Trouvez le spécialiste qu'il vous faut en quelques clics.</p>
        <div class="search-box">
            <input type="text" id="searchDoctorInput" 
                   placeholder="Rechercher par nom, spécialité ou ville..."
                   style="flex:2; min-width:200px;">
            <button onclick="searchDoctors()"><i class="fas fa-search"></i> Rechercher</button>
        </div>
        <div style="margin-top: 15px; font-size: 13px; opacity: 0.8;">
            <i class="fas fa-info-circle"></i> Exemples: "Cardiologie", "Antananarivo", "Rakoto"
        </div>
    </div>
</section>

<!-- STATISTIQUES -->
<section class="stats-section">
    <div class="stats-grid" id="statsContainer">
        <div class="stat-card">
            <i class="fas fa-user-md"></i>
            <div class="stat-number" id="statDoctors">...</div>
            <div class="stat-label">Médecins disponibles</div>
        </div>
        <div class="stat-card">
            <i class="fas fa-users"></i>
            <div class="stat-number" id="statPatients">...</div>
            <div class="stat-label">Patients inscrits</div>
        </div>
        <div class="stat-card">
            <i class="fas fa-calendar-check"></i>
            <div class="stat-number" id="statRdvs">...</div>
            <div class="stat-label">Rendez-vous pris</div>
        </div>
        <div class="stat-card">
            <i class="fas fa-star"></i>
            <div class="stat-number" id="statRating">...</div>
            <div class="stat-label">Note moyenne</div>
        </div>
    </div>
</section>

<!-- MÉDECINS EN VEDETTE -->
<section class="featured-section" id="medecins">
    <h2 class="section-title">🌟 <span>Médecins</span> les plus consultés</h2>
    <div class="doctors-grid" id="topDoctorsContainer">
        <div style="text-align: center; padding: 40px;">
            <i class="fas fa-spinner fa-spin"></i> Chargement...
        </div>
    </div>
    <div style="text-align: center; margin-top: 30px;">
        <a href="${pageContext.request.contextPath}/search" class="btn-cta" style="background: #1a73e8; color: white;">
            Voir tous les médecins <i class="fas fa-arrow-right"></i>
        </a>
    </div>
</section>

<!-- DERNIERS AVIS -->
<section class="reviews-section" id="avis">
    <div class="reviews-container">
        <h2 class="section-title">💬 Ce que disent <span>nos patients</span></h2>
        <div class="reviews-grid" id="reviewsContainer">
            <div style="text-align: center; padding: 40px;">
                <i class="fas fa-spinner fa-spin"></i> Chargement des avis...
            </div>
        </div>
    </div>
</section>

<!-- CTA -->
<section class="cta-section">
    <h2>Prêt à prendre soin de votre santé ?</h2>
    <p>Rejoignez des milliers de patients qui nous font confiance</p>
    <button onclick="openRegisterModal()" class="btn-cta" style="border: none; cursor: pointer;">
        <i class="fas fa-user-plus"></i> Créer un compte gratuitement
    </button>
</section>

<!-- MODAL DE CONNEXION AVEC IFRAME -->
<div id="loginModal" class="iframe-modal" style="display:none;">
    <div class="iframe-modal-content">
        <div class="iframe-modal-header">
            <h3><i class="fas fa-sign-in-alt"></i> Connexion à RDV Medical</h3>
            <span class="iframe-modal-close" onclick="closeLoginModal()">&times;</span>
        </div>
        <div class="iframe-modal-body">
            <iframe id="loginIframe" src="${pageContext.request.contextPath}/views/shared/login.jsp" frameborder="0"></iframe>
        </div>
    </div>
</div>

<!-- MODAL D'INSCRIPTION AVEC IFRAME -->
<div id="registerModal" class="iframe-modal" style="display:none;">
    <div class="iframe-modal-content">
        <div class="iframe-modal-header">
            <h3><i class="fas fa-user-plus"></i> Inscription à RDV Medical</h3>
            <span class="iframe-modal-close" onclick="closeRegisterModal()">&times;</span>
        </div>
        <div class="iframe-modal-body">
            <iframe id="registerIframe" src="${pageContext.request.contextPath}/views/shared/register.jsp" frameborder="0"></iframe>
        </div>
    </div>
</div>

<!-- FOOTER -->
<footer class="footer">
    <div class="footer-container">
        <p><i class="fas fa-stethoscope"></i> RDV Medical - Simplifiez vos rendez-vous médicaux</p>
        <p>&copy; 2025 RDV Medical. Tous droits réservés.</p>
    </div>
</footer>

<script>
    let isLoggedIn = false;
    
    <c:if test="${not empty sessionScope.utilisateur}">
        isLoggedIn = true;
    </c:if>
    
    // ========== GESTION DES MODALS ==========
    function openLoginModal() {
        const modal = document.getElementById('loginModal');
        const iframe = document.getElementById('loginIframe');
        iframe.src = iframe.src; // Recharger l'iframe
        modal.style.display = 'flex';
    }
    
    function closeLoginModal() {
        document.getElementById('loginModal').style.display = 'none';
    }
    
    function openRegisterModal() {
        const modal = document.getElementById('registerModal');
        const iframe = document.getElementById('registerIframe');
        iframe.src = iframe.src; // Recharger l'iframe
        modal.style.display = 'flex';
    }
    
    function closeRegisterModal() {
        document.getElementById('registerModal').style.display = 'none';
    }
    
    // ========== ÉCOUTER LES MESSAGES DE L'IFRAME ==========
    window.addEventListener('message', function(event) {
        // Vérifier l'origine du message (sécurité)
        if (event.origin !== window.location.origin) return;
        
        console.log("[landing.jsp] Message reçu:", event.data);
        
        // Vérifier si c'est un objet avec type login_success
        if (typeof event.data === 'object' && event.data.type === 'login_success') {
            console.log("[landing.jsp] Connexion réussie, rôle:", event.data.role);
            closeLoginModal();
            
            // Rediriger en fonction du rôle
            const role = event.data.role;
            if (role === 'patient') {
                window.location.href = '${pageContext.request.contextPath}/patient?action=dashboard';
            } else if (role === 'medecin') {
                window.location.href = '${pageContext.request.contextPath}/medecin?action=dashboard';
            } else if (role === 'admin') {
                window.location.href = '${pageContext.request.contextPath}/admin?action=dashboard';
            } else {
                // Par défaut, rediriger vers le dashboard patient
                window.location.href = '${pageContext.request.contextPath}/patient?action=dashboard';
            }
        } else if (event.data === 'login_success') {
            // Pour compatibilité avec l'ancien format
            console.log("[landing.jsp] Connexion réussie (ancien format)");
            closeLoginModal();
            window.location.href = '${pageContext.request.contextPath}/patient?action=dashboard';
        } else if (typeof event.data === 'object' && event.data.type === 'register_success') {
            console.log("[landing.jsp] Inscription réussie");
            closeRegisterModal();
            alert('Inscription réussie ! Veuillez vous connecter.');
            openLoginModal();
        }
    });
    
    // ========== FERMER LES MODALS EN CLIQUANT EN DEHORS ==========
    window.onclick = function(event) {
        const loginModal = document.getElementById('loginModal');
        const registerModal = document.getElementById('registerModal');
        
        if (event.target === loginModal) closeLoginModal();
        if (event.target === registerModal) closeRegisterModal();
    }
    
    // ========== FONCTIONS EXISTANTES ==========
    function loadStats() {
        fetch('${pageContext.request.contextPath}/api/stats')
            .then(response => response.json())
            .then(data => {
                document.getElementById('statDoctors').innerText = data.totalMedecins || 0;
                document.getElementById('statPatients').innerText = data.totalPatients || 0;
                document.getElementById('statRdvs').innerText = data.totalRdvs || 0;
                document.getElementById('statRating').innerHTML = (data.noteMoyenne || 0).toFixed(1) + ' <span style="font-size:14px;">/5</span>';
            })
            .catch(error => console.error('Erreur chargement stats:', error));
    }

    function loadTopDoctors() {
        fetch('${pageContext.request.contextPath}/api/top-doctors')
            .then(response => response.json())
            .then(data => {
                const container = document.getElementById('topDoctorsContainer');
                if (data.doctors && data.doctors.length > 0) {
                    let html = '';
                    data.doctors.forEach(doctor => {
                        const stars = generateStars(doctor.noteMoyenne);
                        const photoHtml = doctor.photo ? 
                            '<img src="' + doctor.photo + '" style="width:100%; height:100%; object-fit:cover;">' : 
                            '<i class="fas fa-user-md"></i>';
                        
                        html += '<div class="doctor-card" onclick="window.location.href=\'' + window.location.origin + '${pageContext.request.contextPath}/search?action=profile&id=' + doctor.id + '\'">' +
                            '<div class="doctor-img">' + photoHtml + '</div>' +
                            '<div class="doctor-info">' +
                            '<div class="doctor-name">Dr. ' + doctor.nom + '</div>' +
                            '<div class="doctor-specialty"><i class="fas fa-stethoscope"></i> ' + doctor.specialite + '</div>' +
                            '<div class="doctor-location"><i class="fas fa-map-marker-alt"></i> ' + doctor.lieu + '</div>' +
                            '<div class="doctor-rating">' +
                            '<span class="stars">' + stars + '</span>' +
                            '<span>(' + doctor.nbAvis + ' avis)</span>' +
                            '</div>' +
                            '<button class="btn-rdv" onclick="event.stopPropagation(); prendreRdv(\'' + doctor.id + '\')">' +
                            '<i class="fas fa-calendar-plus"></i> Prendre RDV</button>' +
                            '</div>' +
                            '</div>';
                    });
                    container.innerHTML = html;
                } else {
                    container.innerHTML = '<div style="text-align: center; padding: 40px;">Aucun médecin disponible pour le moment.</div>';
                }
            })
            .catch(error => console.error('Erreur chargement médecins:', error));
    }
    
    function prendreRdv(doctorId) {
        if (isLoggedIn) {
            window.location.href = '${pageContext.request.contextPath}/rdv?action=form&idmed=' + doctorId;
        } else {
            openLoginModal();
        }
    }

    function loadLatestReviews() {
        fetch('${pageContext.request.contextPath}/api/latest-reviews')
            .then(response => response.json())
            .then(data => {
                const container = document.getElementById('reviewsContainer');
                if (data.reviews && data.reviews.length > 0) {
                    let html = '';
                    data.reviews.forEach(review => {
                        const stars = generateStars(review.note);
                        const initial = review.patientNom ? review.patientNom.charAt(0).toUpperCase() : 'P';
                        html += '<div class="review-card">' +
                            '<div class="review-header">' +
                            '<div class="review-avatar">' + initial + '</div>' +
                            '<div>' +
                            '<div class="review-patient">' + (review.patientNom || 'Patient') + '</div>' +
                            '<div class="review-date">' + review.date + '</div>' +
                            '</div>' +
                            '</div>' +
                            '<div class="review-stars">' + stars + '</div>' +
                            '<div class="review-text">"' + escapeHtml(review.commentaire.substring(0, 150)) + (review.commentaire.length > 150 ? '...' : '') + '"</div>' +
                            '<div style="margin-top: 10px; font-size: 12px; color: #1a73e8;">' +
                            '<i class="fas fa-user-md"></i> Dr. ' + review.medecinNom +
                            '</div>' +
                            '</div>';
                    });
                    container.innerHTML = html;
                } else {
                    container.innerHTML = '<div style="text-align: center; padding: 40px;">Aucun avis pour le moment. Soyez le premier à donner votre avis !</div>';
                }
            })
            .catch(error => console.error('Erreur chargement avis:', error));
    }

    function generateStars(note) {
        let stars = '';
        for (let i = 1; i <= 5; i++) {
            if (i <= note) {
                stars += '<i class="fas fa-star"></i>';
            } else if (i - 0.5 <= note) {
                stars += '<i class="fas fa-star-half-alt"></i>';
            } else {
                stars += '<i class="far fa-star"></i>';
            }
        }
        return stars;
    }

    function escapeHtml(text) {
        if (!text) return '';
        return text.replace(/[&<>]/g, function(m) {
            if (m === '&') return '&amp;';
            if (m === '<') return '&lt;';
            if (m === '>') return '&gt;';
            return m;
        });
    }

    function searchDoctors() {
        const query = document.getElementById('searchDoctorInput').value.trim();
        if (query) {
            const encodedQuery = encodeURIComponent(query);
            window.location.href = '${pageContext.request.contextPath}/search?q=' + encodedQuery;
        } else {
            alert('Veuillez entrer un nom, une spécialité ou une ville.');
        }
    }

    document.getElementById('searchDoctorInput').addEventListener('keypress', function(e) {
        if (e.key === 'Enter') {
            searchDoctors();
        }
    });

    loadStats();
    loadTopDoctors();
    loadLatestReviews();
</script>

</body>
</html>