<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="tr">
<head>
    <meta charset="UTF-8">
    <title>Sipariş Yönetimi - Admin</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<div class="container mt-5">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h2>Sipariş Yönetimi</h2>
        <a href="${pageContext.request.contextPath}/admin/dashboard" class="btn btn-secondary">Panele Dön</a>
    </div>

    <div class="card shadow-sm">
        <div class="card-body">
            <table class="table table-bordered table-hover text-center align-middle mb-0">
                <thead class="table-dark">
                <tr>
                    <th>Sipariş No</th>
                    <th>Kullanıcı ID</th>
                    <th>Tarih</th>
                    <th>Toplam Tutar</th>
                    <th>Mevcut Durum</th>
                    <th>Durum Güncelle</th>
                    <th>İşlemler</th>
                </tr>
                </thead>
                <tbody>
                <c:forEach var="order" items="${listOrder}">
                    <tr>
                        <td class="fw-bold">#${order.id}</td>
                        <td>${order.userId}</td>
                        <td><fmt:formatDate value="${order.orderDate}" pattern="dd.MM.yyyy HH:mm"/></td>
                        <td><fmt:formatNumber value="${order.totalAmount}" type="number" minFractionDigits="2" maxFractionDigits="2"/> TL</td>
                        <td>
                                <span class="badge
                                    ${order.status == 'Beklemede' ? 'bg-warning text-dark' : ''}
                                    ${order.status == 'Hazırlanıyor' ? 'bg-info text-dark' : ''}
                                    ${order.status == 'Kargoya Verildi' ? 'bg-primary' : ''}
                                    ${order.status == 'Tamamlandı' ? 'bg-success' : ''}
                                    ${order.status == 'İptal Edildi' ? 'bg-danger' : ''}
                                ">
                                        ${order.status}
                                </span>
                        </td>
                        <td>
                            <form action="${pageContext.request.contextPath}/admin/orders" method="post" class="d-flex justify-content-center m-0">
                                <input type="hidden" name="orderId" value="${order.id}">
                                <select name="status" class="form-select form-select-sm me-2" style="width: 150px;">
                                    <option value="Beklemede" ${order.status == 'Beklemede' ? 'selected' : ''}>Beklemede</option>
                                    <option value="Hazırlanıyor" ${order.status == 'Hazırlanıyor' ? 'selected' : ''}>Hazırlanıyor</option>
                                    <option value="Kargoya Verildi" ${order.status == 'Kargoya Verildi' ? 'selected' : ''}>Kargoya Verildi</option>
                                    <option value="Tamamlandı" ${order.status == 'Tamamlandı' ? 'selected' : ''}>Tamamlandı</option>
                                    <option value="İptal Edildi" ${order.status == 'İptal Edildi' ? 'selected' : ''}>İptal Edildi</option>
                                </select>
                                <button type="submit" class="btn btn-outline-success btn-sm">Uygula</button>
                            </form>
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
</div>

</body>
</html>