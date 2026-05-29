<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="tr">
<head>
  <meta charset="UTF-8">
  <title>Giriş Yap - E-Ticaret Portalı</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<div class="container mt-5">
  <div class="row justify-content-center">
    <div class="col-md-5">
      <div class="card shadow">
        <div class="card-header bg-success text-white text-center">
          <h4>Giriş Yap</h4>
        </div>
        <div class="card-body">
          <c:if test="${not empty errorMessage}">
            <div class="alert alert-danger">${errorMessage}</div>
          </c:if>
          <c:if test="${param.registered == 'true'}">
            <div class="alert alert-success">Kayıt başarılı! Şimdi giriş yapabilirsiniz.</div>
          </c:if>

          <form action="${pageContext.request.contextPath}/login" method="post">
            <div class="mb-3">
              <label class="form-label">E-posta</label>
              <input type="email" name="email" class="form-control" required>
            </div>
            <div class="mb-3">
              <label class="form-label">Şifre</label>
              <input type="password" name="password" class="form-control" required>
            </div>
            <button type="submit" class="btn btn-success w-100">Giriş Yap</button>
          </form>
        </div>
        <div class="card-footer text-center">
          Hesabınız yok mu? <a href="${pageContext.request.contextPath}/register">Kayıt Ol</a>
        </div>
      </div>
    </div>
  </div>
</div>

</body>
</html>