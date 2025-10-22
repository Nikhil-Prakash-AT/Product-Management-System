<%@ page import="java.sql.*" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<jsp:include page="/sidebar.jsp" />

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>View Products - Product Management System</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>

<div class="content">
  <div class="page-header mb-4">
    <h2>📦 All Products</h2>
  </div>

  <div class="card-slim">
    <div class="table-responsive">
      <table class="table table-bordered table-hover align-middle text-center">
        <thead>
          <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Price (₹)</th>
            <th>Quantity</th>
            <th>Actions</th>
          </tr>
        </thead>
        <tbody>
          <%
            final String DB_URL = "jdbc:mysql://localhost:3306/productdb";
            final String DB_USER = "root";
            final String DB_PASSWORD = "Nikkie@1911";

            Connection con = null;
            PreparedStatement ps = null;
            ResultSet rs = null;
            try {
              Class.forName("com.mysql.cj.jdbc.Driver");
              con = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);

              ps = con.prepareStatement("SELECT * FROM products ORDER BY id DESC");
              rs = ps.executeQuery();

              boolean hasData = false;
              while (rs.next()) {
                hasData = true;
          %>
          <tr>
            <td><%= rs.getInt("id") %></td>
            <td><%= rs.getString("name") %></td>
            <td><%= rs.getDouble("price") %></td>
            <td><%= rs.getInt("quantity") %></td>
            <td>
              <a href="editProduct.jsp?id=<%= rs.getInt("id") %>" class="btn btn-warning btn-sm">Edit</a>
              <a href="DeleteProductServlet?id=<%= rs.getInt("id") %>" class="btn btn-danger btn-sm"
                 onclick="return confirm('Delete this product?');">Delete</a>
            </td>
          </tr>
          <%
              }
              if (!hasData) {
          %>
          <tr>
            <td colspan="5" class="text-muted">No products found. Add one from Add Product page.</td>
          </tr>
          <%
              }
            } catch (Exception e) {
              out.println("<tr><td colspan='5' style='color:red;'>Error: " + e.getMessage() + "</td></tr>");
              e.printStackTrace();
            } finally {
              try { if (rs != null) rs.close(); } catch (Exception ignored) {}
              try { if (ps != null) ps.close(); } catch (Exception ignored) {}
              try { if (con != null) con.close(); } catch (Exception ignored) {}
            }
          %>
        </tbody>
      </table>
    </div>
  </div>
</div>

</body>
</html>
