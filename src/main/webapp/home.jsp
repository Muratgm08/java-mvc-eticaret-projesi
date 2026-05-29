<%--
  Created by IntelliJ IDEA.
  User: murat
  Date: 24.05.2026
  Time: 21:59
  To change this template use File | Settings | File Templates.
--%>


<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="tr">
<head>
    <meta charset="UTF-8">
    <title>Ana Sayfa - E-Ticaret Portalı</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="${pageContext.request.contextPath}/css/style.css" rel="stylesheet">
</head>
<body class="bg-light">

<nav class="navbar navbar-expand-lg navbar-dark bg-dark mb-4">
    <div class="container">
        <a class="navbar-brand" href="${pageContext.request.contextPath}/home">E-Ticaret Portalı</a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav ms-auto">
                <c:choose>
                    <c:when test="${not empty sessionScope.loggedInUser}">
                        <li class="nav-item"><span class="nav-link text-info fw-bold">Hoş geldin, ${sessionScope.loggedInUser.fullName}</span></li>
                        <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/my-orders">Siparişlerim</a></li>
                        <c:if test="${sessionScope.loggedInUser.role == 'ADMIN'}">
                            <li class="nav-item"><a class="nav-link fw-bold text-warning" href="${pageContext.request.contextPath}/admin/dashboard"><i class="fas fa-cog"></i> Admin Paneli</a></li>
                        </c:if>
                        <li class="nav-item"><a class="nav-link text-danger" href="${pageContext.request.contextPath}/logout">Çıkış Yap</a></li>
                    </c:when>
                    <c:otherwise>
                        <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/login">Giriş Yap</a></li>
                        <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/register">Kayıt Ol</a></li>
                    </c:otherwise>
                </c:choose>
                <li class="nav-item"><a class="nav-link btn btn-outline-warning ms-2 text-dark" href="${pageContext.request.contextPath}/cart">🛒 Sepetim</a></li>
            </ul>
        </div>
    </div>
</nav>
<div class="row mb-4">
    <div class="col-12">
        <div class="p-5 text-center bg-dark text-white rounded-3 shadow" style="background: linear-gradient(45deg, #2b5876, #4e4376);">
            <h1 class="display-5 fw-bold"><i class="fas fa-rocket text-warning"></i> Büyük Yaz İndirimleri Başladı!</h1>
            <p class="col-lg-8 mx-auto fs-5 mt-3">
                Seçili bilgisayar, telefon ve aksesuarlarda %50'ye varan indirim fırsatlarını kaçırmayın.
                Stoklar tükenmeden sepetinizi doldurun.
            </p>
            <a href="${pageContext.request.contextPath}/home" class="btn btn-warning btn-lg mt-2 fw-bold shadow-sm">
                Hemen Keşfet <i class="fas fa-arrow-right ms-2"></i>
            </a>
        </div>
    </div>
</div>
<div class="container">
    <div class="row">
        <div class="col-md-3 mb-4">
            <div class="card">
                <div class="card-header bg-primary text-white">
                    Kategoriler
                </div>
                <div class="list-group list-group-flush">
                    <a href="${pageContext.request.contextPath}/home" class="list-group-item list-group-item-action ${empty param.category ? 'active' : ''}">
                        Tüm Ürünler
                    </a>
                    <c:forEach var="category" items="${categories}">
                        <a href="${pageContext.request.contextPath}/home?category=${category.id}"
                           class="list-group-item list-group-item-action ${param.category == category.id ? 'active' : ''}">
                                ${category.name}
                        </a>
                    </c:forEach>
                </div>
            </div>
        </div>

        <div class="col-md-9">
            <div class="row">
                <c:if test="${empty products}">
                    <div class="col-12">
                        <div class="alert alert-warning" role="alert">
                            Bu kategoride henüz ürün bulunmamaktadır.
                        </div>
                    </div>
                </c:if>

                <c:forEach var="product" items="${products}">
                    <div class="col-md-4 mb-4">
                        <div class="card h-100 shadow-sm">
                            <img src="${not empty product.imageUrl ? product.imageUrl : 'https://via.placeholder.com/300x200?text=Gorsel+Yok'}" class="card-img-top" alt="${product.name}">
                            <div class="card-body">
                                <h5 class="card-title text-truncate" title="${product.name}">${product.name}</h5>
                                <h6 class="card-subtitle mb-2 text-success fw-bold">${product.price} TL</h6>
                                <p class="card-text small text-muted text-truncate">${product.description}</p>
                            </div>
                            <div class="card-footer bg-white border-top-0 d-flex justify-content-between align-items-center">
                                <a href="${pageContext.request.contextPath}/product?id=${product.id}" class="btn btn-outline-info btn-sm">Detay</a>

                                <c:choose>
                                    <c:when test="${product.stock > 0}">
                                        <form action="${pageContext.request.contextPath}/cart" method="post" class="m-0">
                                            <input type="hidden" name="productId" value="${product.id}">
                                            <button type="submit" class="btn btn-primary btn-sm">Sepete Ekle</button>
                                        </form>
                                    </c:when>
                                    <c:otherwise>
                                        <button class="btn btn-secondary btn-sm" disabled>Stokta Yok</button>
                                    </c:otherwise>
                                </c:choose>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
