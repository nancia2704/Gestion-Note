<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<html>
<head>
    <title>Ajouter Demande</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/AjoutDemande.css">
</head>
<body>

<div class="container">
    <div class="header">
        <h1>Ajouter une Demande</h1>
        <a href="/demandes" class="btn-back">← Retour à la liste</a>
    </div>
    
    <div class="card">
        <div class="card-body">
            
            <c:if test="${not empty error}">
                <div class="alert alert-error">
                    ⚠️ ${error}
                </div>
            </c:if>
            
            <form action="/demandes" method="post">
                <div class="form-group">
                    <label for="client">Client <span>*</span></label>
                    <select id="client" name="client.idClient">
                        <c:forEach var="c" items="${clients}">
                            <option value="${c.idClient}">
                                ${c.nom}
                            </option>
                        </c:forEach>
                    </select>
                    <c:if test="${not empty errors.client}">
                        <div class="field-error">${errors.client}</div>
                    </c:if>
                </div>
                
                <div class="form-group">
                    <label for="lieu">Lieu <span>*</span></label>
                    <input type="text" id="lieu" name="lieu" value="${demande.lieu}" 
                           placeholder="Nom du lieu" required>
                    <c:if test="${not empty errors.lieu}">
                        <div class="field-error">${errors.lieu}</div>
                    </c:if>
                </div>
                
                <div class="form-group">
                    <label for="district">District <span>*</span></label>
                    <input type="text" id="district" name="district" value="${demande.district}" 
                           placeholder="Nom du district" required>
                    <c:if test="${not empty errors.district}">
                        <div class="field-error">${errors.district}</div>
                    </c:if>
                </div>
                
                <button type="submit">Ajouter la demande</button>
            </form>
        </div>
    </div>
</div>

</body>
</html>