<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="tr">
<head>
    <meta charset="UTF-8">
    <title>Ürün Formu - Admin</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-md-8">
            <div class="card shadow">
                <div class="card-header bg-primary text-white">
                    <h4 class="mb-0">
                        <c:choose>
                            <c:when test="${product != null}">Ürün Düzenle</c:when>
                            <c:otherwise>Yeni Ürün Ekle</c:otherwise>
                        </c:choose>
                    </h4>
                </div>
                <div class="card-body">

                    <c:if test="${not empty errorMessage}">
                        <div class="alert alert-danger">${errorMessage}</div>
                    </c:if>

                    <form action="${pageContext.request.contextPath}/admin/products" method="post">

                        <c:if test="${product != null}">
                            <input type="hidden" name="id" value="${product.id}" />
                        </c:if>

                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Ürün Adı <span class="text-danger">*</span></label>
                                <input type="text" name="name" class="form-control" value="${product.name}" required>
                            </div>

                            <div class="col-md-6 mb-3">
                                <label class="form-label">Kategori <span class="text-danger">*</span></label>
                                <select name="categoryId" class="form-select" required>
                                    <option value="">Seçiniz...</option>
                                    <c:forEach var="cat" items="${categories}">
                                        <option value="${cat.id}" <c:if test="${product != null && product.categoryId == cat.id}">selected</c:if>>
                                                ${cat.name}
                                        </option>
                                    </c:forEach>
                                </select>
                            </div>
                        </div>

                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Fiyat (TL) <span class="text-danger">*</span></label>
                                <input type="number" step="0.01" name="price" class="form-control" value="${product.price}" min="0.01" required>
                            </div>

                            <div class="col-md-6 mb-3">
                                <label class="form-label">Stok Miktarı <span class="text-danger">*</span></label>
                                <input type="number" name="stock" class="form-control" value="${product.stock}" min="0" required>
                            </div>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Ürün Görsel URL</label>
                            <input type="text" name="imageUrl" class="form-control" value="${product.imageUrl}" placeholder="https://...">
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Açıklama</label>
                            <textarea name="description" class="form-control" rows="4">${product.description}</textarea>
                        </div>

                        <div class="form-check mb-4">
                            <input class="form-check-input" type="checkbox" name="isActive" id="activeCheck"
                                   <c:if test="${product == null || product.active}">checked</c:if> >
                            <label class="form-check-label" for="activeCheck">
                                Aktif (Sitede Gösterilsin)
                            </label>
                        </div>

                        <div class="d-flex justify-content-between">
                            <a href="${pageContext.request.contextPath}/admin/products" class="btn btn-secondary">İptal</a>
                            <button type="submit" class="btn btn-success">Kaydet</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>

</body>
</html>