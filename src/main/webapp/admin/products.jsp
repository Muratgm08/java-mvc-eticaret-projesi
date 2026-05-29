<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="tr">
<head>
    <meta charset="UTF-8">
    <title>Ürün Yönetimi - Admin</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<div class="container mt-5">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h2>Ürün Yönetimi</h2>
        <div>
            <a href="${pageContext.request.contextPath}/admin/products?action=new" class="btn btn-success">+ Yeni Ürün Ekle</a>
            <a href="${pageContext.request.contextPath}/admin/dashboard" class="btn btn-secondary">Panele Dön</a>
        </div>
    </div>

    <div class="card shadow-sm">
        <div class="card-body">
            <table class="table table-bordered table-hover text-center align-middle mb-0">
                <thead class="table-dark">
                <tr>
                    <th>ID</th>
                    <th>Görsel</th>
                    <th>Ürün Adı</th>
                    <th>Kategori</th>
                    <th>Fiyat</th>
                    <th>Stok</th>
                    <th>Durum</th>
                    <th>İşlemler</th>
                </tr>
                </thead>
                <tbody>
                <c:forEach var="prod" items="${listProduct}">
                    <tr>
                        <td>${prod.id}</td>
                        <td>
                            <img src="${not empty prod.imageUrl ? prod.imageUrl : 'https://via.placeholder.com/50'}" alt="Ürün" style="width: 50px; height: 50px; object-fit: cover; border-radius: 5px;">
                        </td>
                        <td class="fw-bold">${prod.name}</td>
                        <td>
                            <c:forEach var="cat" items="${listCategory}">
                                <c:if test="${cat.id == prod.categoryId}">
                                    ${cat.name}
                                </c:if>
                            </c:forEach>
                        </td>
                        <td><fmt:formatNumber value="${prod.price}" type="number" minFractionDigits="2" maxFractionDigits="2"/> TL</td>
                        <td>
                                <span class="badge ${prod.stock > 10 ? 'bg-success' : (prod.stock > 0 ? 'bg-warning text-dark' : 'bg-danger')}">
                                        ${prod.stock}
                                </span>
                        </td>
                        <td>
                            <c:choose>
                                <c:when test="${prod.active}"><span class="badge bg-success">Aktif</span></c:when>
                                <c:otherwise><span class="badge bg-danger">Pasif</span></c:otherwise>
                            </c:choose>
                        </td>
                        <td>
                            <a href="${pageContext.request.contextPath}/admin/products?action=edit&id=${prod.id}" class="btn btn-primary btn-sm">Düzenle</a>
                            <a href="${pageContext.request.contextPath}/admin/products?action=delete&id=${prod.id}" class="btn btn-danger btn-sm" onclick="return confirm('Bu ürünü pasif yapmak istediğinize emin misiniz?');">Sil</a>
                        </td>
                    </tr>
                </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
</div>

</body>
</html>