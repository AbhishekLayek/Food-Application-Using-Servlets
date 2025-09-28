<%@page import="com.dao.CustomerDao"%>
<%@page import="com.dto.Item"%>
<%@page import="com.dto.Customer"%>
<%@page import="com.dto.Branch"%>
<%@page import="com.dto.User"%>
<%@page import="com.dto.FoodOrder"%>
<%@page import="java.util.List"%>
<%@page import="com.dao.FoodOrderDao"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Staff Page</title>
<script type="module" src="https://unpkg.com/ionicons@7.1.0/dist/ionicons/ionicons.esm.js"></script>
<script nomodule src="https://unpkg.com/ionicons@7.1.0/dist/ionicons/ionicons.js"></script>
<style>
    /* Applying the same styles as in adminDashboard.jsp */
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
        width: 200px;
        display: flex;
        justify-content: space-between;
    }
    p {
        font-size: 15px;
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
    <!-- Java Code for session and data retrieval -->
    <%
        User staff = (User) session.getAttribute("staff");
        Branch branch = staff.getBranchs().get(0);
        List<Item> listOfItem = null;
        Customer c = null;

        List<FoodOrder> list = new FoodOrderDao().findByFoodOrderStatus();
    %>
    
    <!-- Navigation bar -->
    <div class="nav">
    	<div>
    		<p>Staff Name: <%= staff.getName() %></p>
    		<p>Branch Name: <%= branch.getBranchname() %></p>
    		<p>Branch ID: <%= branch.getId() %></p>
    	</div>
   
        <div class="option">
            <a href="home.jsp">Home</a>
            <a href="logout">Logout</a>
        </div>
    </div>
    
    
    <!-- Food Order Table -->
    <table>
        <tr>
            <th>SN</th>
            <th>BRANCH ID</th>
            <th>CUST ID</th>
            <th>CUST NAME</th>
            <th>CUST MOB</th>
            <th>ADDRESS</th>
            <th>FOODORDER ID</th>
            <th>FOODORDER TIME</th>
            <th>PRICE</th>
            <th>STATUS</th>
            <th>VIEW ITEM</th>
            <th>TAKE</th>
        </tr>
        
        <% int id = 1;
        for (FoodOrder f : list) {
            if (f.getBranchId() == branch.getId()) {
                c = new CustomerDao().findCustomerByID(f.getCustId());
        %>
            <tr>
                <td><%= id++ %></td>
                <td><%= branch.getId() %></td>
                <td><%= c.getId() %></td>
                <td><%= c.getName() %></td>
                <td><%= c.getMob() %></td>
                <td><%= c.getAddress() %></td>
                <td><%= f.getId() %></td>
                <td><%= f.getOrdertime() %></td>
                <td><%= f.getTotalprice() %></td>
                <td><%= f.isStatus() %></td>
                <td><a href="viewItem.jsp?foid=<%= f.getId() %>">View Item</a></td>
                <td><a href="takeFoodOrder?foid=<%= f.getId() %>&cid=<%= c.getId() %>&bid=<%= branch.getId() %>">Take</a></td>
            </tr>
        <% 
            }
        } 
        %>
    </table>
</body>
</html>
