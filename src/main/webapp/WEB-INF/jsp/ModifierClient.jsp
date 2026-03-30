<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<html>
<head>
    <title>Modifier Client</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/ModifierClient.css">
</head>
<body>

<div class="container">
    <div class="header">
        <h1>Modifier Client</h1>
        <a href="/clients" class="btn-back">← Retour</a>
    </div>
    
    <div class="card">
        <div class="card-body">
            <form action="/clients" method="post">
                <input type="hidden" name="idClient" value="${client.idClient}" />
                
                <div class="form-group">
                    <label>Nom :</label>
                    <input type="text" name="nom" value="${client.nom}" />
                </div>
                
                <div class="form-group">
                    <label>Contact :</label>
                    <input type="number" name="contact" value="${client.contact}" />
                </div>
                
                <button type="submit">Modifier</button>
            </form>
        </div>
    </div>
</div>

</body>
</html>