<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<html>
<head>
    <title>Modifier Devis</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/ModifierDevis.css">
</head>

<body>
<div class="container">

    <!-- HEADER -->
    <div class="header">
        <h1>Modifier Devis</h1>
        <a href="${pageContext.request.contextPath}/devis" class="btn-back">← Retour à la liste</a>
    </div>

    <!-- FORMULAIRE DE MODIFICATION -->
    <div class="form-wrapper">
        <form action="${pageContext.request.contextPath}/devis/update" method="post">

            <!-- ID du devis caché -->
            <input type="hidden" name="idDevis" value="${devis.idDevis}" />

            <!-- Demande (lecture seule) -->
            <div class="form-group">
                <label>Demande :</label>
                <input type="text" value="${devis.demande.lieu}" readonly />
            </div>

            <!-- Type de devis (selection depuis la base) -->
            <div class="form-group">
                <label>Type de devis :</label>
                <select name="idTypeDevis" required>
                    <c:forEach var="t" items="${types}">
                        <option value="${t.idTypeDevis}" 
                            ${t.idTypeDevis == devis.typedevis.idTypeDevis ? 'selected' : ''}>
                            ${t.libelle}
                        </option>
                    </c:forEach>
                </select>
            </div>

            <!-- Bouton enregistrer -->
            <div class="form-group">
                <button type="submit" class="btn-submit">Enregistrer</button>
            </div>

        </form>
    </div>

</div>
</body>
</html>
