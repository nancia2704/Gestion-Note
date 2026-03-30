<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<%
    String currentPage = (String) request.getAttribute("currentPage");
    if (currentPage == null) currentPage = "home";
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard - Gestion</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/Layout.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/ListeClient.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/ListeDemande.css">
</head>
<body>

<div class="dashboard">
    <!-- Sidebar FIXE -->
    <aside class="sidebar">
        <div class="logo">
            <h2>ETU3546</h2>
            <p>Société de forage</p>
        </div>
        
        <ul class="nav-menu">
            <li class="nav-item">
                <a href="${pageContext.request.contextPath}/clients" class="nav-link ${currentPage == 'clients' ? 'active' : ''}">
                    <span class="nav-icon">👥</span>
                    <span>Clients</span>
                </a>
            </li>
            <li class="nav-item">
                <a href="${pageContext.request.contextPath}/demandes" class="nav-link ${currentPage == 'demandes' ? 'active' : ''}">
                    <span class="nav-icon">📋</span>
                    <span>Demandes</span>
                </a>
            </li>
            <li class="nav-item">
                <a href="${pageContext.request.contextPath}/devis" class="nav-link ${currentPage == 'devis' ? 'active' : ''}">
                    <span class="nav-icon">📋</span>
                    <span>Devis</span>
                </a>
            </li>
        </ul>
    </aside>
    
    <!-- Main Content -->
    <main class="main-content">
        <div class="content-area">
            <c:choose>
            <c:when test="${currentPage == 'home'}">
                <jsp:include page="home.jsp" />
            </c:when>

            <c:when test="${currentPage == 'clients'}">
                <jsp:include page="client.jsp" />
            </c:when>

            <c:when test="${currentPage == 'demandes'}">
                <jsp:include page="demande.jsp" />
            </c:when>

            <c:when test="${currentPage == 'AjoutClient'}">
                <jsp:include page="AjoutClient.jsp" />
            </c:when>

            <c:when test="${currentPage == 'ModifierClient'}">
                <jsp:include page="ModifierClient.jsp" />
            </c:when>

            <c:when test="${currentPage == 'AjoutDemande'}">
                <jsp:include page="AjoutDemande.jsp" />
            </c:when>

            <c:when test="${currentPage == 'ModifierDemande'}">
                <jsp:include page="ModifierDemande.jsp" />
            </c:when>

            <c:when test="${currentPage == 'devis'}">
                <jsp:include page="Devis.jsp" />
            </c:when>

            <c:when test="${currentPage == 'AjoutDevis'}">
                <jsp:include page="AjoutDevis.jsp" />
            </c:when>

            <c:otherwise>
                <jsp:include page="home.jsp" />
            </c:otherwise>
        </c:choose>

        </div>
    </main>
</div>

</body>
</html>