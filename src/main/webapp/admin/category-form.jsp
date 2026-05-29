<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="tr">
<head>
    <meta charset="UTF-8">
    <title>Kategori Formu - Admin</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-md-6">
            <div class="card shadow">
                <div class="card-header bg-primary text-white">
                    <h4 class="mb-0">
                        <c:choose>
                            <c:when test="${category != null}">Kategori Düzenle</c:when>
                            <c:otherwise>Yeni Kategori Ekle</c:otherwise>
                        </c:choose>
                    </h4>
                </div>
                <div class="card-body">
                    <form action="${pageContext.request.contextPath}/admin/categories" method="post">

                        <c:if test="${category != null}">
                            <input type="hidden" name="id" value="${category.id}" />
                        </c:if>

                        <div class="mb-3">
                            <label class="form-label">Kategori Adı <span class="text-danger">*</span></label>
                            <input type="text" name="name" class="form-control" value="${category.name}" required>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Açıklama</label>
                            <textarea name="description" class="form-control" rows="3">${category.description}</textarea>
                        </div>

                        <div class="form-check mb-4">
                            <input class="form-check-input" type="checkbox" name="isActive" id="activeCheck"
                                   <c:if test="${category == null || category.active}">checked</c:if> >
                            <label class="form-check-label" for="activeCheck">
                                Aktif (Sitede Gösterilsin)
                            </label>
                        </div>

                        <div class="d-flex justify-content-between">
                            <a href="${pageContext.request.contextPath}/admin/categories" class="btn btn-secondary">İptal</a>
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