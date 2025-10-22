<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="sidebar.jsp" %>
<div class="content">
    <div class="container mt-5">
        <h2 class="mb-4 text-primary">Welcome to the Admin Dashboard 👋</h2>

        <div class="row g-4">
            <div class="col-md-4">
                <div class="card text-center shadow-sm border-0">
                    <div class="card-body">
                        <h5 class="card-title text-secondary">Total Products</h5>
                        <h2 class="text-success">12</h2> <!-- (We'll make it dynamic later) -->
                    </div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card text-center shadow-sm border-0">
                    <div class="card-body">
                        <h5 class="card-title text-secondary">Add Product</h5>
                        <a href="addProduct.jsp" class="btn btn-primary">Go ➕</a>
                    </div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card text-center shadow-sm border-0">
                    <div class="card-body">
                        <h5 class="card-title text-secondary">View All</h5>
                        <a href="viewProducts.jsp" class="btn btn-success">View 📦</a>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
