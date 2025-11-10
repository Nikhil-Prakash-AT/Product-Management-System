# 🛍️ Product Management System (Java Web Project)

A full-featured **Product Management System** built using **Java (JSP, Servlets, JDBC)** and **MySQL**, designed with a **modern, responsive admin dashboard** interface.

---

## 🚀 Project Overview

This project allows administrators to manage products efficiently through an interactive web interface.  
It includes functionalities such as:

✅ Adding new products  
✅ Viewing product details in a table format  
✅ Editing existing product details  
✅ Deleting products  
✅ Fully responsive layout with sidebar navigation  
✅ Stylish dark sidebar + light content theme for modern look  

---

## 🧠 Technologies Used

| Layer | Technology |
|-------|-------------|
| Frontend | HTML5, CSS3, Bootstrap 5, JSP |
| Backend | Java (Servlets, JDBC) |
| Database | MySQL |
| Server | Apache Tomcat |
| IDE | Eclipse |
| Version Control | Git & GitHub |

---

## 📂 Project Structure




ProductManagementSystem/
│
├── src/
│ ├── com.product.dao/
│ │ └── ProductDAO.java
│ ├── com.product.model/
│ │ └── Product.java
│ └── com.product.servlet/
│ └── ProductServlet.java
│
├── WebContent/
│ ├── addProduct.jsp
│ ├── editProduct.jsp
│ ├── viewProduct.jsp
│ ├── index.jsp
│ ├── sidebar.jsp
│ └── style.css
│
└── database/
└── productdb.sql




---

## 💡 Features

- **Dashboard Overview** – Displays product summary cards (Total Products, Add Product, etc.)
- **Add Product Page** – Easily add new products to the database
- **View Products Page** – Shows all products in a neat table with Edit/Delete options
- **Edit Product Page** – Update product details instantly
- **Responsive Sidebar** – Collapsible sidebar with hover effects and smooth transitions
- **Modern UI** – Consistent colors, spacing, and visual hierarchy for a professional admin look

---

## ⚙️ Installation & Setup
 
Step 1: Clone the Repository
  ```bash
  git clone https://github.com/Nikhil-Prakash-AT/Product-Management-System.git

Step 2: Import into Eclipse

  Open Eclipse IDE

  Click File → Import → Existing Projects into Workspace

  Browse to your cloned folder and click Finish

Step 3: Configure Database

 1. Open MySQL and create a database:

 CREATE DATABASE productdb;

  2. Create the table

 CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    category VARCHAR(100),
    price DOUBLE,
    description VARCHAR(255)
);

   3.Update database credentials in DBConnection.java

Step 4: Run the Project

Right-click on the project → Run As → Run on Server

Choose Apache Tomcat and start the server

Visit: http://localhost:8080/ProductManagementSystem/




🧭 Future Enhancements

   .Add user authentication (Admin login system)

   .Implement search & filter in product list

   .Add image upload feature for each product

   .Create API endpoints for product management

   .Improve data validation and error handling



👨‍💻 Author

Nikhil Prakash A T
🎓 M.Com Student | 💻 Java Developer | 🌟 Passionate about Web Technologies
