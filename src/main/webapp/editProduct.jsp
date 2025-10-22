<%@ page import="java.sql.*" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<jsp:include page="/sidebar.jsp" />

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Edit Product</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <style>.content{margin-left:240px;padding:24px;min-height:100vh;background:#f8f9fa;}</style>
</head>
<body>
  <%
    String id = request.getParameter("id");
    String name = ""; double price = 0; int qty = 0;
    if(id!=null){
      try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection c = DriverManager.getConnection("jdbc:mysql://localhost:3306/productdb","root","Nikkie@1911");
        PreparedStatement ps = c.prepareStatement("SELECT * FROM products WHERE id=?");
        ps.setInt(1,Integer.parseInt(id));
        ResultSet rs = ps.executeQuery();
        if(rs.next()){ name=rs.getString("name"); price=rs.getDouble("price"); qty=rs.getInt("quantity"); }
        c.close();
      } catch(Exception ex){ ex.printStackTrace(); }
    }
  %>

  <div class="content">
    <div class="container" style="max-width:600px;">
      <h3 class="mb-3">✏️ Edit Product</h3>
      <form action="UpdateProductServlet" method="post" class="card p-4">
        <input type="hidden" name="id" value="<%= id %>"/>
        <div class="mb-3"><label>Name</label><input name="name" class="form-control" value="<%=name%>" required/></div>
        <div class="mb-3"><label>Price</label><input name="price" type="number" step="0.01" class="form-control" value="<%=price%>" required/></div>
        <div class="mb-3"><label>Quantity</label><input name="quantity" type="number" class="form-control" value="<%=qty%>" required/></div>
        <button class="btn btn-primary w-100" type="submit">Update Product</button>
      </form>
    </div>
  </div>
</body>
</html>
