<%@ page contentType="text/html;charset=UTF-8" %>

<div class="welcome">
    <h1>Bienvenue</h1>
    <p>Sélectionnez un module dans le menu de gauche</p>
</div>

<div class="content-card">
    <h3>Accès rapide</h3>
    <p>Choisissez un module pour commencer</p>
    <div style="display: flex; gap: 1rem; justify-content: center; margin-top: 1rem;">
        <a href="${pageContext.request.contextPath}/clients" class="btn-module">
            👥 Clients
        </a>
        <a href="${pageContext.request.contextPath}/demandes" class="btn-module">
            📋 Demandes
        </a>
         <a href="${pageContext.request.contextPath}/devis" class="btn-module">
            📋 Devis
        </a>
    </div>
</div>