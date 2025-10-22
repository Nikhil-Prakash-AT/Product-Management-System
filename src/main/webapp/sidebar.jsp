<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
<link href="css/styles.css" rel="stylesheet">

<%
    String uri = request.getRequestURI();
%>

<!-- Hamburger (mobile toggle) -->
<button class="hamburger" onclick="toggleSidebar()">☰</button>

<div class="sidebar" id="sidebar">
  <h4>🛍️ PMS Admin</h4>

  <a class="nav-link <%= uri.endsWith("index.jsp") ? "active" : "" %>" href="index.jsp">
    <i class="bi bi-speedometer2"></i> Dashboard
  </a>

  <a class="nav-link <%= uri.endsWith("addProduct.jsp") ? "active" : "" %>" href="addProduct.jsp">
    <i class="bi bi-plus-circle"></i> Add Product
  </a>

  <a class="nav-link <%= uri.endsWith("viewProducts.jsp") ? "active" : "" %>" href="viewProducts.jsp">
    <i class="bi bi-box"></i> View Products
  </a>

  <a class="nav-link" href="LogoutServlet">
    <i class="bi bi-box-arrow-right"></i> Logout
  </a>
</div>

<script>
  function toggleSidebar() {
    document.getElementById("sidebar").classList.toggle("active");
  }
</script>
