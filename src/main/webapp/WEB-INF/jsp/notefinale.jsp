<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Tableau de bord des notes</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/Notefinale.css">
</head>
<body>
    <div class="container">
        <div class="card">
            <div class="card-header">
                <h2>
                    <i class="fas fa-chart-line"></i>
                    Notes
                    <i class="fas fa-chevron-right" style="font-size: 20px; opacity: 0.4;"></i>
                </h2>
                <div class="subtitle">Suivi des performances académiques</div>
            </div>
            
            <div class="card-content">
                <!-- Statistiques -->
                <div class="stats-container">
                    <div class="stat-item">
                        <div class="stat-value">${notes.size()}</div>
                        <div class="stat-label">Total notes</div>
                    </div>
                    <div class="stat-item">
                        <div class="stat-value">
                            <c:set var="max" value="0"/>
                            <c:forEach var="n" items="${notes}">
                                <c:if test="${n > max}">
                                    <c:set var="max" value="${n}"/>
                                </c:if>
                            </c:forEach>
                            ${max}
                        </div>
                        <div class="stat-label">Note maximale</div>
                    </div>
                    <div class="stat-item">
                        <div class="stat-value">
                            <c:set var="min" value="${notes[0]}"/>
                            <c:forEach var="n" items="${notes}">
                                <c:if test="${n < min}">
                                    <c:set var="min" value="${n}"/>
                                </c:if>
                            </c:forEach>
                            ${min}
                        </div>
                        <div class="stat-label">Note minimale</div>
                    </div>
                </div>
                
                <!-- Tableau des notes -->
                <div class="table-wrapper">
                    <table>
                        <thead>
                            <tr>
                                <th><i class="fas fa-users"></i> Notes des étudiants</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="n" items="${notes}" varStatus="status">
                                <tr style="animation-delay: ${status.index * 0.05}s">
                                    <td>
                                        <i class="fas fa-file-pen"></i>
                                        ${n}/20
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
                
                <!-- Note finale -->
                <div class="note-finale">
                    <div class="note-finale-content">
                        <span class="note-finale-label">Résultat final</span>
                        <div class="note-finale-value">
                            ${noteFinale}/20
                            <span>points</span>
                        </div>
                        
                        <!-- Barre de progression -->
                        <div class="progress-bar">
                            <div class="progress-fill" style="width: ${(noteFinale * 5)}%"></div>
                        </div>
                        
                        <!-- Mention -->
                        
                        
                    </div>
                </div>
            </div>
        </div>
    </div>
</body>
</html>