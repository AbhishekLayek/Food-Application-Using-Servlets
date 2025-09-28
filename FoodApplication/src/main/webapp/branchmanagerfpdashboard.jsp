<%@page import="java.util.List"%>
<%@page import="com.dto.FoodProduct"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>BranchManager Dashboard</title>

<!-- Include ionicons and styles similar to branchmanager.jsp -->
<script type="module" src="https://unpkg.com/ionicons@7.1.0/dist/ionicons/ionicons.esm.js"></script>
<script nomodule src="https://unpkg.com/ionicons@7.1.0/dist/ionicons/ionicons.js"></script> 
<style>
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
    .nav{
        display: flex;
        justify-content: space-between;
    }
    .option{
        display: flex;
        justify-content: space-between;
    }
    p {
        font-size: 20px;
        font-weight: 500;
        margin-bottom: 20px;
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
    .option{
    	width: 420px;
    }
    a {
        color: white;
        text-decoration: none;
        font-weight: bold;
        padding: 10px 20px;
        border: 2px solid #3187A2;
        border-radius: 5px;
        position: relative;
        display: inline-block;
        transition: background-color 0.4s, color 0.4s, box-shadow 0.4s;
    }
    a:hover {
        background-color: #3187A2;
        color: white;
        box-shadow: 0 0 10px #3187A2, 0 0 20px #3187A2;
    }
    .menu{
    	min-height: 80vh;
    	display: flex;
    	flex-direction: column;
    	justify-content: center;
    	align-items: center;
    }
</style>
</head>
<body>

    <%
        // Fetch the list of Food Products from session
        List<FoodProduct> list = (List<FoodProduct>) session.getAttribute("listoffp");
        
        // Implement pagination logic
        int itemsPerPage = 6; // Number of items to display per page
        int totalProducts = list.size(); // Total number of food products
        int totalPages = (int) Math.ceil((double) totalProducts / itemsPerPage); // Calculate total pages

        // Get current page from request, default is 1
        String pageParam = request.getParameter("page");
        int currentPage = (pageParam != null) ? Integer.parseInt(pageParam) : 1;

        // Calculate start and end index for the current page
        int start = (currentPage - 1) * itemsPerPage;
        int end = Math.min(start + itemsPerPage, totalProducts);
    %>
	<div class="nav">
		<p>Menu Id : </p>
		<div class="option">
			<a href="home.jsp">HOME</a>
        	<a href="createfoodproduct.jsp">ADD FOOD PRODUCT</a>
        	<a href="logout">LOGOUT</a>
    	</div>
	</div>
    <table>
        <tr>
            <th>S.NO</th>
            <th>Food Product Id</th>
            <th>Food Product Name</th>
            <th>Availability</th>
            <th>About</th>
            <th>Price</th>
            <th>Type</th>
            <th>Change Status</th>
            <th>UPDATE</th>
            <th>DELETE</th>
        </tr>

        <!-- Java Code for displaying food products -->
        <%
            int i = start + 1;
            for (int j = start; j < end; j++) {
                FoodProduct f = list.get(j);
        %>
                <tr>
                    <td><%= i++ %></td>
                    <td><%= f.getId() %></td>
                    <td><%= f.getName() %></td>
                    <td><%= f.isAvailability() %></td>
                    <td><%= f.getAbout() %></td>
                    <td><%= f.getPrice() %></td>
                    <td><%= f.getType() %></td>
                    <td><a href="changeAvailability?id=<%= f.getId() %>">CHANGE STATUS</a></td>
                    <td><a href="updatefoodproduct.jsp?fpid=<%= f.getId() %>">UPDATE</a></td>
                    <td><a href="deletefoodproduct?fpid=<%= f.getId() %>">DELETE</a></td>
                </tr>
        <% } %>
    </table>

    <!-- Pagination Links -->
    <div style="text-align:right;">
        <% if (currentPage > 1) { %>
            <a href="branchmanagerfpDashboard.jsp?page=<%= currentPage - 1 %>">Previous</a>
        <% } %>

        <% for (int p = 1; p <= totalPages; p++) { %>
            <a href="branchmanagerfpDashboard.jsp?page=<%= p %>" style="<%= (p == currentPage) ? "font-weight:bold;" : "" %>">
                <%= p %>
            </a>
        <% } %>

        <% if (currentPage < totalPages) { %>
            <a href="branchmanagerfpDashboard.jsp?page=<%= currentPage + 1 %>">Next</a>
        <% } %>
    </div>
</body>
</html>
