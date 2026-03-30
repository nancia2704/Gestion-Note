<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<html>
<head>
    <title>Ajouter Client</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/AjoutClient.css">
</head>
<body>

<div class="container">
    <div class="header">
        <h1>Formulaire Client</h1>
        <a href="/clients" class="btn-back">← Retour</a>
    </div>
    
    <div class="card">
        <div class="card-body">
            
            <c:if test="${not empty error}">
                <div class="alert alert-error">
                    ⚠️ ${error}
                </div>
            </c:if>
            
            <form action="/clients" method="post">
                <input type="hidden" name="idClient" value="${client.idClient}" />
                
                <div class="form-group">
                    <label for="nom">Nom <span>*</span></label>
                    <input type="text" id="nom" name="nom" value="${client.nom}" 
                           placeholder="Nom du client" required>
                    <c:if test="${not empty errors.nom}">
                        <div class="field-error">${errors.nom}</div>
                    </c:if>
                </div>
                
                <div class="form-group">
                    <label for="contact">Contact <span>*</span></label>
                    <input type="text" id="contact" name="contact" value="${client.contact}" 
                           placeholder="Email ou téléphone" required>
                    <c:if test="${not empty errors.contact}">
                        <div class="field-error">${errors.contact}</div>
                    </c:if>
                </div>
                
                <div class="form-actions">
                    <a href="/clients" class="btn-cancel">Annuler</a>
                    <button type="submit" class="btn-submit">Enregistrer</button>
                </div>
            </form>
        </div>
    </div>
</div>

</body>
</html>