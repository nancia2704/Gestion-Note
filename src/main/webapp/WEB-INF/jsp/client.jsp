<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<html>
<head>
    <title>Liste Clients</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/ListeClient.css">
</head>
<body>

<div class="container">
    <div class="header">
        <h1>Liste des Clients</h1>
        <a href="/clients/new" class="btn-add">+ Ajouter un client</a>
    </div>
    
    <div class="table-wrapper">
        <table>
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Nom</th>
                    <th>Contact</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="c" items="${clients}">
                    <tr>
                        <td>${c.idClient}</td>
                        <td>${c.nom}</td>
                        <td>${c.contact}</td>
                        <td class="actions">
                            <a href="/clients/edit/${c.idClient}" class="btn-edit">Modifier</a>
                            <a href="/clients/delete/${c.idClient}" class="btn-delete">Supprimer</a>
                        </td>
                    </tr>
                </c:forEach>
                
                <c:if test="${empty clients}">
                    <tr>
                        <td colspan="4" class="empty-state">Aucun client enregistré</td>
                    </tr>
                </c:if>
            </tbody>
        </table>
    </div>
</div>

</body>
</html>
