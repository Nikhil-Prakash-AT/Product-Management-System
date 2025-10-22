<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<jsp:include page="/sidebar.jsp" />

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Add Product</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <style>.content{margin-left:240px;padding:24px;min-height:100vh;background:#f8f9fa;}</style>
</head>
<body>
  <div class="content">
    <div class="container" style="max-width:600px;">
      <h3 class="mb-3">➕ Add New Product</h3>
      <form action="ProductServlet" method="post" class="card p-4">
        <div class="mb-3"><label class="form-label">Product Name</label><input name="name" class="form-control" required/></div>
        <div class="mb-3"><label class="form-label">Price</label><input name="price" type="number" step="0.01" class="form-control" required/></div>
        <div class="mb-3"><label class="form-label">Quantity</label><input name="quantity" type="number" class="form-control" required/></div>
        <button class="btn btn-primary w-100" type="submit">Add Product</button>
      </form>
    </div>
  </div>
</body>
</html>
