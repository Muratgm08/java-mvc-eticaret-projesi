<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="tr">
<head>
    <meta charset="UTF-8">
    <title>Sipariş Başarılı - E-Ticaret Portalı</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<nav class="navbar navbar-dark bg-dark mb-5">
    <div class="container">
        <a class="navbar-brand" href="${pageContext.request.contextPath}/home">E-Ticaret Portalı</a>
    </div>
</nav>

<div class="container">
    <div class="row justify-content-center">
        <div class="col-md-6 text-center">
            <div class="card shadow border-success">
                <div class="card-body py-5">
                    <h1 class="display-1 text-success mb-4">✓</h1>
                    <h2 class="card-title text-success mb-3">Siparişiniz Başarıyla Oluşturuldu!</h2>
                    <p class="card-text text-muted mb-4">
                        Bizi tercih ettiğiniz için teşekkür ederiz. Siparişinizin durumunu "Siparişlerim" sayfasından takip edebilirsiniz.
                    </p>
                    <a href="${pageContext.request.contextPath}/home" class="btn btn-primary">Alışverişe Devam Et</a>
                    <a href="${pageContext.request.contextPath}/my-orders"</a> </div>
            </div>
        </div>
    </div>
</div>

</body>
</html>