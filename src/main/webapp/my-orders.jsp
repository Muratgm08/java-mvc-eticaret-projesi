<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %> <!DOCTYPE html>
<html lang="tr">
<head>
    <meta charset="UTF-8">
    <title>Siparişlerim - E-Ticaret Portalı</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<nav class="navbar navbar-expand-lg navbar-dark bg-dark mb-4">
    <div class="container">
        <a class="navbar-brand" href="${pageContext.request.contextPath}/home">E-Ticaret Portalı</a>
        <div class="collapse navbar-collapse">
            <ul class="navbar-nav ms-auto">
                <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/home">Ana Sayfa</a></li>
                <li class="nav-item"><a class="nav-link text-danger" href="${pageContext.request.contextPath}/logout">Çıkış Yap</a></li>
            </ul>
        </div>
    </div>
</nav>

<div class="container">
    <h2 class="mb-4">Geçmiş Siparişlerim</h2>

    <c:if test="${empty orders}">
        <div class="alert alert-info" role="alert">
            Henüz bir siparişiniz bulunmamaktadır.
        </div>
    </c:if>

    <c:if test="${not empty orders}">
        <div class="card shadow-sm">
            <div class="card-body">
                <table class="table table-hover align-middle text-center">
                    <thead class="table-dark">
                    <tr>
                        <th>Sipariş No</th>
                        <th>Tarih</th>
                        <th>Toplam Tutar</th>
                        <th>Durum</th>
                        <th>İşlem</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach var="order" items="${orders}">
                        <tr>
                            <td><strong>#${order.id}</strong></td>
                            <td>
                                <fmt:formatDate value="${order.orderDate}" pattern="dd.MM.yyyy - HH:mm"/>
                            </td>
                            <td>
                                <fmt:formatNumber value="${order.totalAmount}" type="number" minFractionDigits="2" maxFractionDigits="2"/> TL
                            </td>
                            <td>
                                <c:choose>
                                    <c:when test="${order.status == 'Beklemede'}">
                                        <span class="badge bg-warning text-dark px-3 py-2">${order.status}</span>
                                    </c:when>
                                    <c:when test="${order.status == 'Hazırlanıyor'}">
                                        <span class="badge bg-info text-dark px-3 py-2">${order.status}</span>
                                    </c:when>
                                    <c:when test="${order.status == 'Kargoya Verildi'}">
                                        <span class="badge bg-primary px-3 py-2">${order.status}</span>
                                    </c:when>
                                    <c:when test="${order.status == 'Tamamlandı'}">
                                        <span class="badge bg-success px-3 py-2">${order.status}</span>
                                    </c:when>
                                    <c:when test="${order.status == 'İptal Edildi'}">
                                        <span class="badge bg-danger px-3 py-2">${order.status}</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="badge bg-secondary px-3 py-2">${order.status}</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            <td>
                                <a href="${pageContext.request.contextPath}/admin/orders?action=detail&id=${order.id}" class="btn btn-info btn-sm text-white">Detay</a>
                            </td>
                        </tr>
                    </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>
    </c:if>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>