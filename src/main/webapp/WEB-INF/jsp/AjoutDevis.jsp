<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<html>
<head>
    <title>Ajouter Devis</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/AjoutDemande.css">

    <!-- Pour ajouter/supprimer dynamiquement les détails -->
    <script>
        function ajouterDetail() {
            const container = document.getElementById("detailsContainer");

            const div = document.createElement("div");
            div.classList.add("detail-row");

            div.innerHTML = `
                <input type="text" name="libelle" placeholder="Libellé" required />
                <input type="number" name="quantite" placeholder="quantite" min=1 value="1"" required />
                <input type="number" name="montant" placeholder="Montant" step="0.01" required />
                <button type="button" onclick="this.parentElement.remove()">❌</button>
            `;
            container.appendChild(div);
        }
    </script>

</head>

<body>

<div class="container">

    <div class="header">
        <h1>Ajouter un Devis</h1>
        <a href="/devis" class="btn-back">← Retour à la liste</a>
    </div>

    <div class="card">
        <div class="card-body">

            <!-- ================= ERROR ================= -->
            <c:if test="${not empty error}">
                <div class="alert alert-error">
                    ⚠️ ${error}
                </div>
            </c:if>

            <!-- ================= FORM ================= -->
            <form action="/devis/save" method="post">

                <!-- ================= DEMANDE ================= -->
                <div class="form-group">
                    <label for="demande">Demande <span>*</span></label>

                    <select id="demande" name="idDemande" required>
                        <option value="">-- Choisir une demande --</option>

                        <c:forEach var="d" items="${demandes}">
                            <option value="${d.idDemande}">
                                ${d.client.nom} - ${d.lieu} (${d.district})
                            </option>
                        </c:forEach>

                    </select>
                </div>

                <!-- ================= TYPE DEVIS ================= -->
                <div class="form-group">
                    <label for="type">Type de devis <span>*</span></label>

                    <select id="type" name="idTypeDevis" required>
                        <option value="">-- Choisir un type --</option>

                        <c:forEach var="t" items="${types}">
                            <option value="${t.idTypeDevis}">
                                ${t.libelle}
                            </option>
                        </c:forEach>

                    </select>
                </div>

                <!-- ================= DETAILS ================= -->
                <div class="form-group">
                    <label>Détails du devis :</label>

                    <div id="detailsContainer">
                        <div class="detail-row">
                            <input type="text" name="libelle" placeholder="Libellé" required />
                             <td>
                            <input type="number" name="quantite" placeholder="Quantité" min="1" value="1" required>
                        </td>
                            <input type="number" name="montant" placeholder="Montant" step="0.01" required />
                        </div>
                    </div>

                    <button type="button" onclick="ajouterDetail()">+ Ajouter un détail</button>
                </div>

                <!-- ================= BUTTON ================= -->
                <button type="submit">Créer le devis</button>

            </form>

        </div>
    </div>

</div>

</body>
</html>
