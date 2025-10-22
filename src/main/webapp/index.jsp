<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<jsp:include page="/sidebar.jsp" />

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Dashboard - Product Management System</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <style>
    body { background: #f8f9fa; }
    .content {
      margin-left: 240px;
      padding: 30px;
      min-height: 100vh;
      transition: all 0.3s ease;
    }
    .welcome-text {
      font-size: 1.5rem;
      font-weight: 600;
      margin-bottom: 25px;
      color: #333;
    }
    .card {
      border: none;
      border-radius: 12px;
      transition: transform 0.25s ease, box-shadow 0.25s ease;
    }
    .card:hover {
      transform: translateY(-5px);
      box-shadow: 0 8px 18px rgba(0,0,0,0.1);
    }
    .dashboard-card {
      text-align: center;
      padding: 30px 10px;
      background: white;
    }
    .dashboard-card h5 {
      margin-top: 10px;
      color: #0d6efd;
      font-weight: 600;
    }
    .dashboard-card small {
      color: #6c757d;
    }
    .emoji {
      font-size: 2.2rem;
    }

    @media (max-width: 768px) {
      .content { margin-left: 0; }
    }
  </style>
</head>
<body>

  <div class="content">
    <!-- 👋 Welcome line -->
    <h3 class="welcome-text">
      👋 Welcome, <%= (session != null && session.getAttribute("username") != null)
          ? session.getAttribute("username")
          : "Admin" %>
    </h3>

    <!-- 📊 Dashboard Cards -->
    <div class="row g-4">
      <!-- Total Products -->
      <div class="col-md-4">
        <div class="card dashboard-card shadow-sm">
          <div class="emoji">📦</div>
          <small>Total Products</small>
          <h5>
            <%
              int total = 0;
              try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                java.sql.Connection c = java.sql.DriverManager.getConnection(
                  "jdbc:mysql://localhost:3306/productdb","root","Nikkie@1911"
                );
                java.sql.Statement st = c.createStatement();
                java.sql.ResultSet rs = st.executeQuery("SELECT COUNT(*) FROM products");
                if (rs.next()) total = rs.getInt(1);
                c.close();
              } catch(Exception ex) { total = 0; }
              out.print(total);
            %>
          </h5>
        </div>
      </div>

      <!-- Add Product -->
      <div class="col-md-4">
        <a href="addProduct.jsp" class="text-decoration-none text-dark">
          <div class="card dashboard-card shadow-sm">
            <div class="emoji">➕</div>
            <h5>Add Product</h5>
          </div>
        </a>
      </div>

      <!-- View Products -->
      <div class="col-md-4">
        <a href="viewProducts.jsp" class="text-decoration-none text-dark">
          <div class="card dashboard-card shadow-sm">
            <div class="emoji">🧾</div>
            <h5>View Products</h5>
          </div>
        </a>
      </div>
    </div>
  </div>

</body>
</html>
