<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<html>
<head>
    <title>Liste des Devis</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/Devis.css">
</head>

<body>

<div class="container">

    <!-- HEADER -->
    <div class="header">
        <h1>Liste des Devis</h1>
        <a href="${pageContext.request.contextPath}/devis/new" class="btn-back">
            + Ajouter un devis
        </a>
    </div>

    <!-- TABLE DES DEVIS -->
    <div class="table-wrapper">
        <table>
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Demande</th>
                    <th>Type</th>
                    <th>Statut</th>
                    <th>Date</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="d" items="${devis}">
                    <tr>
                        <td>${d.idDevis}</td>
                        <td>${d.demande.lieu}</td>
                        <td>${d.typedevis.libelle}</td>
                        <td>${d.statut.libelle}</td>
                        <td>${d.daty}</td>
                        <td class="actions">
                            <a href="${pageContext.request.contextPath}/devis/edit/${d.idDevis}" class="btn-edit">Modifier</a>
                            <a href="${pageContext.request.contextPath}/devis/delete/${d.idDevis}" class="btn-delete">Supprimer</a>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>

    <!-- DETAILS DE CHAQUE DEVIS -->
    <div class="details-section">
        <h2>Détails des Devis</h2>

        <c:forEach var="d" items="${devis}">
            <div class="devis-detail-card">
                <h3>Devis #${d.idDevis} - ${d.demande.lieu}</h3>
<table>
    <thead>
        <tr>
            <th>Libellé</th>
            <th>Quantité</th>
            <th>Montant</th>
            <th>Actions</th>
        </tr>
    </thead>

    <tbody>
        <c:set var="total" value="0" />

        <c:forEach var="detail" items="${d.details}">
            <tr>
                <td>${detail.libelle}</td>
                <td>${detail.quantite}</td>
                <td>${detail.montant}</td>

                <td>
                    <form action="${pageContext.request.contextPath}/devis/detail/update" method="post" class="inline-form">
                        <input type="hidden" name="idDetail" value="${detail.idDevisDetail}">

                        <input type="text" name="libelle" value="${detail.libelle}" required>
                        <input type="number" name="quantite" value="${detail.quantite}" min="1" required>
                        <input type="number" name="montant" value="${detail.montant}" step="0.01" required>

                       <button type="submit">Modifier</button>
                    </form>

                    <a href="${pageContext.request.contextPath}/devis/detail/delete/${detail.idDevisDetail}"
                       onclick="return confirm('Supprimer ce détail ?')"
                       class="btn-delete-small">
                      Supprimer
                    </a>
                </td>
            </tr>

            <c:set var="total" value="${total + detail.montant}" />
        </c:forEach>

        <!-- TOTAL -->
        <tr>
            <td colspan="2"><strong>Total</strong></td>
            <td colspan="2"><strong>${total}</strong></td>
        </tr>

        <!-- AJOUT -->
        <tr>
            <form action="${pageContext.request.contextPath}/devis/${d.idDevis}/detail/add" method="post">
                <td>
                    <input type="text" name="libelle" placeholder="Libellé" required>
                </td>
                <td>
                    <input type="number" name="quantite" placeholder="Quantité" required>
                </td>
                <td>
                    <input type="number" name="montant" placeholder="Montant" step="0.01" required>
                </td>
                <td>
                    <button type="submit">Ajouter</button>
                </td>
            </form>
        </tr>

    </tbody>
</table>

            </div>
        </c:forEach>
    </div>

</div>

</body>
</html>
