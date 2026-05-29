<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="tr">
<head>
    <meta charset="UTF-8">
    <title>Kategori Yönetimi - Admin</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<div class="container mt-5">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h2>Kategori Yönetimi</h2>
        <div>
            <a href="${pageContext.request.contextPath}/admin/categories?action=new" class="btn btn-success">+ Yeni Kategori Ekle</a>
            <a href="${pageContext.request.contextPath}/admin/dashboard" class="btn btn-secondary">Panele Dön</a>
        </div>
    </div>

    <div class="card shadow-sm">
        <div class="card-body">
            <table class="table table-bordered table-hover text-center align-middle mb-0">
                <thead class="table-dark">
                <tr>
                    <th>ID</th>
                    <th>Kategori Adı</th>
                    <th>Açıklama</th>
                    <th>Durum</th>
                    <th>İşlemler</th>
                </tr>
                </thead>
                <tbody>
                <c:forEach var="cat" items="${listCategory}">
                    <tr>
                        <td>${cat.id}</td>
                        <td class="fw-bold">${cat.name}</td>
                        <td>${cat.description}</td>
                        <td>
                            <c:choose>
                                <c:when test="${cat.active}">
                                    <span class="badge bg-success">Aktif</span>
                                </c:when>
                                <c:otherwise>
                                    <span class="badge bg-danger">Pasif</span>
                                </c:otherwise>
                            </c:choose>
                        </td>
                        <td>
                            <a href="${pageContext.request.contextPath}/admin/categories?action=edit&id=${cat.id}" class="btn btn-primary btn-sm">Düzenle</a>
                            <a href="${pageContext.request.contextPath}/admin/categories?action=delete&id=${cat.id}" class="btn btn-danger btn-sm" onclick="return confirm('Bu kategoriyi pasif yapmak istediğinize emin misiniz?');">Sil (Pasif Yap)</a>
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