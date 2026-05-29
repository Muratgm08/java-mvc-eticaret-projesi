<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="tr">
<head>
    <meta charset="UTF-8">
    <title>Sipariş Detayı - Admin</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<div class="container mt-5">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h2>Sipariş Detayı (#${order.id})</h2>
        <a href="${pageContext.request.contextPath}/admin/orders" class="btn btn-secondary">Geri Dön</a>
    </div>

    <div class="card shadow-sm mb-4 border-info">
        <div class="card-body">
            <h5 class="card-title text-info border-bottom pb-2">Sipariş Özeti</h5>
            <div class="row mt-3">
                <div class="col-md-6">
                    <p><strong>Sipariş Tarihi:</strong> <fmt:formatDate value="${order.orderDate}" pattern="dd.MM.yyyy HH:mm"/></p>
                    <p><strong>Sipariş Durumu:</strong> <span class="badge bg-secondary">${order.status}</span></p>
                </div>
                <div class="col-md-6">
                    <c:forEach var="u" items="${users}">
                        <c:if test="${u.id == order.userId}">
                            <p><strong>Müşteri:</strong> ${u.fullName}</p>
                            <p><strong>E-posta / Tel:</strong> ${u.email} / ${u.phone}</p>
                            <p><strong>Adres:</strong> ${u.address}</p>
                        </c:if>
                    </c:forEach>
                </div>
            </div>
        </div>
    </div>

    <div class="card shadow-sm">
        <div class="card-header bg-dark text-white">Satın Alınan Ürünler</div>
        <div class="card-body">
            <table class="table table-bordered text-center align-middle mb-0">
                <thead class="table-light">
                <tr>
                    <th>Ürün Adı</th>
                    <th>Birim Fiyat</th>
                    <th>Adet</th>
                    <th>Ara Toplam</th>
                </tr>
                </thead>
                <tbody>
                <c:forEach var="item" items="${orderItems}">
                    <tr>
                        <td class="fw-bold text-start">
                            <c:forEach var="p" items="${products}">
                                <c:if test="${p.id == item.productId}">${p.name}</c:if>
                            </c:forEach>
                        </td>
                        <td><fmt:formatNumber value="${item.unitPrice}" type="number" minFractionDigits="2" maxFractionDigits="2"/> TL</td>
                        <td>${item.quantity}</td>
                        <td class="fw-bold"><fmt:formatNumber value="${item.subtotal}" type="number" minFractionDigits="2" maxFractionDigits="2"/> TL</td>
                    </tr>
                </c:forEach>
                </tbody>
                <tfoot class="table-secondary">
                <tr>
                    <td colspan="3" class="text-end fw-bold">Genel Toplam:</td>
                    <td class="fw-bold text-success fs-5"><fmt:formatNumber value="${order.totalAmount}" type="number" minFractionDigits="2" maxFractionDigits="2"/> TL</td>
                </tr>
                </tfoot>
            </table>
        </div>
    </div>
</div>

</body>
</html>