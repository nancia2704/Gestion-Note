<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<html>
<head>
    <title>Liste Demandes</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/ListeDemande.css">
</head>
<body>

<div class="container">
    <div class="header">
        <h1>Liste des Demandes</h1>
        <a href="/demandes/new" class="btn-add">+ Ajouter une demande</a>
    </div>
    
    <div class="table-wrapper">
        <table>
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Client</th>
                    <th>Lieu</th>
                    <th>District</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="d" items="${demandes}">
                    <tr>
                        <td>${d.idDemande}</td>
                        <td>${d.client.nom}</td>
                        <td>${d.lieu}</td>
                        <td>${d.district}</td>
                        <td>
                            <a href="/demandes/edit/${d.idDemande}">Modifier</a>
                            <a href="/demandes/delete/${d.idDemande}">Supprimer</a>
                        </td>
                    </tr>
                </c:forEach>
                
                <c:if test="${empty demandes}">
                    <tr>
                        <td colspan="5" class="empty-state">Aucune demande enregistrée</td>
                    </tr>
                </c:if>
            </tbody>
        </table>
    </div>
</div>

</body>
</html>