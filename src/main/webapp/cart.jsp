
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %> <!DOCTYPE html>
<html lang="tr">
<head>
    <meta charset="UTF-8">
    <title>Sepetim - E-Ticaret Portalı</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<nav class="navbar navbar-expand-lg navbar-dark bg-dark mb-4">
    <div class="container">
        <a class="navbar-brand" href="${pageContext.request.contextPath}/home">E-Ticaret Portalı</a>
        <div class="collapse navbar-collapse">
            <ul class="navbar-nav ms-auto">
                <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/home">Ana Sayfaya Dön</a></li>
            </ul>
        </div>
    </div>
</nav>

<div class="container">
    <div class="row">
        <div class="col-12">
            <h2 class="mb-4">Alışveriş Sepetim</h2>

            <c:if test="${empty sessionScope.cart}">
                <div class="alert alert-info text-center" role="alert">
                    Sepetinizde henüz ürün bulunmamaktadır.<br>
                    <a href="${pageContext.request.contextPath}/home" class="btn btn-primary mt-3">Alışverişe Başla</a>
                </div>
            </c:if>

            <c:if test="${not empty sessionScope.cart}">
                <div class="card shadow-sm">
                    <div class="card-body">
                        <table class="table table-hover align-middle">
                            <thead class="table-light">
                            <tr>
                                <th>Ürün Adı</th>
                                <th>Birim Fiyat</th>
                                <th style="width: 200px;">Adet</th>
                                <th>Ara Toplam</th>
                                <th>İşlem</th>
                            </tr>
                            </thead>
                            <tbody>
                            <c:set var="totalAmount" value="0" />

                            <c:forEach var="item" items="${sessionScope.cart}">
                                <tr>
                                    <td>${item.product.name}</td>
                                    <td>
                                        <fmt:formatNumber value="${item.product.price}" type="number" minFractionDigits="2" maxFractionDigits="2"/> TL
                                    </td>
                                    <td>
                                        <form action="${pageContext.request.contextPath}/cart" method="post" class="d-flex m-0">
                                            <input type="hidden" name="action" value="update">
                                            <input type="hidden" name="productId" value="${item.product.id}">
                                            <input type="number" name="quantity" value="${item.quantity}" min="1" max="${item.product.stock}" class="form-control form-control-sm me-2" style="width: 70px;">
                                            <button type="submit" class="btn btn-outline-secondary btn-sm">Güncelle</button>
                                        </form>
                                    </td>
                                    <td class="fw-bold">
                                        <fmt:formatNumber value="${item.subtotal}" type="number" minFractionDigits="2" maxFractionDigits="2"/> TL
                                    </td>
                                    <td>
                                        <form action="${pageContext.request.contextPath}/cart" method="post" class="m-0">
                                            <input type="hidden" name="action" value="remove">
                                            <input type="hidden" name="productId" value="${item.product.id}">
                                            <button type="submit" class="btn btn-danger btn-sm">Çıkar</button>
                                        </form>
                                    </td>
                                </tr>
                                <c:set var="totalAmount" value="${totalAmount + item.subtotal}" />
                            </c:forEach>
                            </tbody>
                        </table>
                    </div>
                    <div class="card-footer bg-white text-end py-3">
                        <h4 class="mb-3">Genel Toplam: <span class="text-success"><fmt:formatNumber value="${totalAmount}" type="number" minFractionDigits="2" maxFractionDigits="2"/> TL</span></h4>
                        <a href="${pageContext.request.contextPath}/order" class="btn btn-success btn-lg">Siparişi Tamamla</a>
                    </div>
                </div>
            </c:if>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>