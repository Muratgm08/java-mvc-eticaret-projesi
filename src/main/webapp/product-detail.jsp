<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="tr">
<head>
    <meta charset="UTF-8">
    <title>${product.name} - E-Ticaret Portalı</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<nav class="navbar navbar-expand-lg navbar-dark bg-dark mb-4">
    <div class="container">
        <a class="navbar-brand" href="${pageContext.request.contextPath}/home">E-Ticaret Portalı</a>
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav ms-auto">
                <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/home">Ana Sayfaya Dön</a></li>
                <li class="nav-item"><a class="nav-link btn btn-outline-warning ms-2 text-dark" href="${pageContext.request.contextPath}/cart">🛒 Sepetim</a></li>
            </ul>
        </div>
    </div>
</nav>

<div class="container mt-5">
    <div class="card shadow">
        <div class="row g-0">
            <div class="col-md-5 d-flex align-items-center p-4">
                <img src="${not empty product.imageUrl ? product.imageUrl : 'https://via.placeholder.com/500x500?text=Gorsel+Yok'}"
                     class="img-fluid rounded" alt="${product.name}" style="max-height: 400px; object-fit: contain; width: 100%;">
            </div>

            <div class="col-md-7">
                <div class="card-body p-5">
                    <h2 class="card-title fw-bold mb-3">${product.name}</h2>

                    <h3 class="text-success fw-bold mb-4">
                        <fmt:formatNumber value="${product.price}" type="number" minFractionDigits="2" maxFractionDigits="2"/> TL
                    </h3>

                    <p class="card-text text-muted mb-4" style="font-size: 1.1rem; line-height: 1.6;">
                        ${product.description}
                    </p>

                    <hr class="mb-4">

                    <div class="d-flex align-items-center mb-4">
                        <span class="me-3 fw-bold">Stok Durumu:</span>
                        <c:choose>
                            <c:when test="${product.stock > 10}">
                                <span class="badge bg-success px-3 py-2" style="font-size: 0.9rem;">Stokta Var (${product.stock} adet)</span>
                            </c:when>
                            <c:when test="${product.stock > 0}">
                                <span class="badge bg-warning text-dark px-3 py-2" style="font-size: 0.9rem;">Son ${product.stock} ürün!</span>
                            </c:when>
                            <c:otherwise>
                                <span class="badge bg-danger px-3 py-2" style="font-size: 0.9rem;">Stokta Yok</span>
                            </c:otherwise>
                        </c:choose>
                    </div>

                    <c:choose>
                        <c:when test="${product.stock > 0}">
                            <form action="${pageContext.request.contextPath}/cart" method="post" class="d-flex align-items-center mt-4">
                                <input type="hidden" name="action" value="add">
                                <input type="hidden" name="productId" value="${product.id}">
                                <button type="submit" class="btn btn-primary btn-lg px-5 shadow-sm">🛒 Sepete Ekle</button>
                            </form>
                        </c:when>
                        <c:otherwise>
                            <button class="btn btn-secondary btn-lg px-5 mt-4" disabled>Stokta Yok</button>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>