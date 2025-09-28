<%@page import="com.dto.User"%>
<%@page import="com.dto.Item"%>
<%@page import="java.util.List"%>
<%@page import="com.dto.FoodOrder"%>
<%@page import="com.dao.FoodOrderDao"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Items</title>
<script type="module" src="https://unpkg.com/ionicons@7.1.0/dist/ionicons/ionicons.esm.js"></script>
<script nomodule src="https://unpkg.com/ionicons@7.1.0/dist/ionicons/ionicons.js"></script>
<style>
    /* Reusing styles from staff.jsp */
    * {
        margin: 0;
        padding: 0;
    }
    body {
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background: url(Images/createbranch_background.jpg) no-repeat center center fixed;
        background-size: cover;
        padding: 20px;
        color: #fff;
    }
    .nav {
        display: flex;
        justify-content: space-between;
    }
    .option {
        width: 280px;
        display: flex;
        justify-content: space-between;
    }
    p {
        font-size: 20px;
        font-weight: 500;
        margin-bottom: 10px;
        text-shadow: 1px 1px 2px rgba(0, 0, 0, 0.7);
    }
    table {
        width: 100%;
        border-collapse: collapse;
        margin: 20px 0;
        border-radius: 8px;
        overflow: hidden;
        box-shadow: 0 2px 10px rgba(0, 0, 0, 0.2);
        background-color: transparent;
        backdrop-filter: blur(30px);
        border: 2px solid rgba(255, 255, 255);
    }
    th, td {
        padding: 15px;
        text-align: left;
        border-bottom: 1px solid rgba(255, 255, 255, 0.3);
        background-color: transparent;
    }
    th {
        color: white;
        text-transform: uppercase;
        letter-spacing: 1px;
    }
    tr:nth-child(even) {
        background-color: rgba(255, 255, 255, 0.1);
    }
    tr:hover {
        background-color: rgba(255, 255, 255, 0.2);
    }
    a {
        height: 25px;
        color: white;
        text-decoration: none;
        font-weight: bold;
        padding: 10px 20px;
        border: 2px solid #3187A2;
        border-radius: 5px;
        display: inline-block;
        transition: background-color 0.4s, color 0.4s, box-shadow 0.4s;
    }
    a:hover {
        background-color: #3187A2;
        color: white;
        box-shadow: 0 0 10px #3187A2, 0 0 20px #3187A2;
    }
</style>
</head>
<body>

<%
	User staff = (User) session.getAttribute("staff");
	int foID = Integer.parseInt(request.getParameter("foid"));
	List<Item> list = new FoodOrderDao().foodOrderById(foID).getItems();
%>

<div class="nav">
	<p>Staff Name: <%= staff.getName() %></p>
	<div class="option">
    	<a href="home.jsp">Home</a>
    	<a href="staff.jsp">Back</a>
		<a href="logout">Logout</a>
	</div>
</div>
	
<!-- Table for displaying items -->
<table>
    <tr>
        <th>SN</th>
        <th>Item ID</th>
        <th>Item Name</th>
        <th>Item Type</th>
        <th>Item Price</th>
        <th>Item Quantity</th>
    </tr>
    
    <%
    int i1 = 1;
    for(Item i : list) { %>
        <tr>
            <td><%= i1++ %></td>
            <td><%= i.getId() %></td>
            <td><%= i.getProductName() %></td>
            <td><%= i.getType() %></td>
            <td><%= i.getPrice() %></td>
            <td><%= i.getQuantity() %></td>
        </tr>
    <% } %>
</table>

<!-- Navigation links -->
<div class="option">
</div>

</body>
</html>
