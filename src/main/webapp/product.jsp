<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="beans.Product" %>
<%@ page import="com.fstore.dao.ProductDAO" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<%
    HttpSession sessionUser = request.getSession(false);
    if (sessionUser == null || sessionUser.getAttribute("user") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    ProductDAO dao = new ProductDAO();
    List<Product> list = dao.getAllProducts();
    request.setAttribute("productList", list);
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Products</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background: #f8f9fa;
            font-family: Arial, sans-serif;
        }
        .container-box {
            max-width: 900px;
            margin: 50px auto;
            background: #fff;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
        }
        h2 {
            text-align: center;
            margin-bottom: 25px;
            font-weight: bold;
        }
        .logout-btn {
            margin-top: 20px;
        }
    </style>
</head>
<body>
<div class="container-box">
    <h2>Product List</h2>

    <table class="table table-bordered table-striped text-center">
        <thead class="table-dark">
        <tr>
            <th>Name</th>
            <th>Amount</th>
            <th>Price</th>
        </tr>
        </thead>
        <tbody>
        <c:forEach var="p" items="${productList}">
            <tr>
                <td>${p.name}</td>
                <td>${p.amount}</td>
                <td>${p.price}</td>
            </tr>
        </c:forEach>
        </tbody>
    </table>

    <form action="logout.jsp" method="post" class="text-center logout-btn">
        <button type="submit" class="btn btn-danger w-25">Logout</button>
    </form>
</div>
</body>
</html>

