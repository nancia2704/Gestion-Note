<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<html>
<head>
    <title>Modifier Demande</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/ModifierDemande.css">

</head>
<body>

<div class="container">
    <div class="header">
        <h1>Modifier Demande</h1>
        <a href="/demandes" class="btn-back">← Retour</a>
    </div>
    
    <div class="card">
        <div class="card-body">
            <form action="/demandes" method="post">
                <input type="hidden" name="idDemande" value="${demande.idDemande}" />
                
                <div class="form-group">
                    <label>Client :</label>
                    <select name="client.idClient">
                        <c:forEach var="c" items="${clients}">
                            <option value="${c.idClient}"
                                ${c.idClient == demande.client.idClient ? 'selected' : ''}>
                                ${c.nom}
                            </option>
                        </c:forEach>
                    </select>
                </div>
                
                <div class="form-group">
                    <label>Lieu :</label>
                    <input type="text" name="lieu" value="${demande.lieu}" />
                </div>
                
                <div class="form-group">
                    <label>District :</label>
                    <input type="text" name="district" value="${demande.district}" />
                </div>
                
                <button type="submit">Modifier</button>
            </form>
        </div>
    </div>
</div>

</body>
</html>