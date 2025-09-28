<%@page import="com.dto.Customer"%>
<%@page import="com.dto.Branch"%>
<%@page import="java.util.List"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Customer Dashboard</title>
<script type="module" src="https://unpkg.com/ionicons@7.1.0/dist/ionicons/ionicons.esm.js"></script>
<script nomodule src="https://unpkg.com/ionicons@7.1.0/dist/ionicons/ionicons.js"></script>
<style>
            * {
            margin: 0;
            padding: 0;
        }
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: url(Images/gourmet-cheeseburger-sesame-seed-bun-photographed-indoors-generative-ai.jpg) no-repeat center center fixed;
            background-size: cover;
            padding: 20px;
            color: #fff;
        }
        .nav{
        	display: flex;
        	justify-content: space-between;
        }
        .option{
        	width: 200px;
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
            background-color: transparent; /* Fully transparent */
            backdrop-filter: blur(30px);
            border: 2px solid rgba(255, 255, 255);
        }
        th, td {
            padding: 15px;
            text-align: left;
            border-bottom: 1px solid rgba(255, 255, 255, 0.3); /* Light border for clarity */
            background-color: transparent; /* Fully transparent */
        }
        th {
            color: white;
            text-transform: uppercase;
            letter-spacing: 1px;
        }
        tr:nth-child(even) {
            background-color: rgba(255, 255, 255, 0.1); /* Slightly visible for readability */
        }
        tr:hover {
            background-color: rgba(255, 255, 255, 0.2); /* Light hover effect */
        }
        a {
            color: white; /* Text color */
            text-decoration: none;
            font-weight: bold;
            margin-right: 10px;
            padding: 10px 20px;
            border: 2px solid #3187A2; /* Blue border */
            border-radius: 5px;
            position: relative;
            display: inline-block;
            transition: background-color 0.4s, color 0.4s, box-shadow 0.4s;
        }
        a:hover {
            background-color: #3187A2; /* Keep the blue background on hover */
            color: white; /* Text color */
            box-shadow: 0 0 10px #3187A2, 0 0 20px #3187A2; /* Blue glow effect */
        }
        .popup {
            width: 380px;
            height: 320px;
            background-color: #fff;
            border-radius: 6px;
            position: fixed;
            left: 50%;
            top: 50%;
            transform: translate(-50%, -50%);
            text-align: center;
            padding: 30px;
            color: #000;
            box-shadow: 0px 0px 10px rgba(0, 0, 0, 0.1);
            z-index: 9999;
        }
        .check {
            color: #ff0000;
            font-size: 50px;
            margin-top: 30px;
        }
        .popup h2 {
            margin: 0;
            font-size: 24px;
        }
        .popup p {
            margin-top: 10px;
            font-size: 18px;
        }
        .popup button {
            width: 40%;
            padding: 10px 0;
            margin-top: 30px;
            background-color: #007BFF;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            box-shadow: 0 0 0 2px rgba(0, 0, 0, 0.5);
        }
        .popup button:hover {
            background-color: #0056b3;
        }
        .ok{
        	margin-right: 20px;
        }
</style>
</head>
<body>

<%
	Customer c = (Customer)session.getAttribute("customer");
	// Fetch the list of branches and pagination details
	List<Branch> listOfBranch = (List<Branch>)session.getAttribute("list");
	int itemsPerPage = 6; // Number of items per page
	int totalBranches = listOfBranch.size();
	int totalPages = (int) Math.ceil((double) totalBranches / itemsPerPage);
	String pageParam = request.getParameter("page");
	int currentPage = (pageParam != null) ? Integer.parseInt(pageParam) : 1;
	int start = (currentPage - 1) * itemsPerPage;
	int end = Math.min(start + itemsPerPage, totalBranches);
%>

<div class="nav">
		<p>Customer Name : <%= c.getName() %></p>
		<div class="option">
			<a href="home.jsp">Home</a>
			<a href="logout">Logout</a>
		</div>
	</div>
<!-- Table displaying branches -->
<table>
    <tr>
        <th>S.NO</th>
        <th>Branch No</th>
        <th>Branch Name</th>
        <th>Branch Address</th>
        <th>Branch Phone No</th>
        <th>See Menu</th>
        <th>Delete</th>
    </tr>
    <% 
        int i = start + 1;
        for (int j = start; j < end; j++) {
            Branch b = listOfBranch.get(j);
    %>
    <tr>
        <td><%= i++ %></td>
        <td><%= b.getId() %></td>
        <td><%= b.getBranchname() %></td>
        <td><%= b.getAddress() %></td>
        <td><%= b.getPhonenumber() %></td>
        <td><a href="viewMenu?id=<%= b.getId() %>">MENU</a></td>
        <td><a href="#" onclick="confirmDelete('<%= b.getId() %>')">DELETE</a></td>
    </tr>
    <% } %>
</table>

<!-- Pagination Links -->
<div style="text-align:right;">
    <% if (currentPage > 1) { %>
        <a href="customerDashboard.jsp?page=<%= currentPage - 1 %>">Previous</a>
    <% } %>

    <% for (int p = 1; p <= totalPages; p++) { %>
        <a href="customerDashboard.jsp?page=<%= p %>" style="<%= (p == currentPage) ? "font-weight:bold;" : "" %>">
            <%= p %>
        </a>
    <% } %>

    <% if (currentPage < totalPages) { %>
        <a href="customerDashboard.jsp?page=<%= currentPage + 1 %>">Next</a>
    <% } %>
</div>

<!-- Delete Confirmation Popup -->
<div class="popup" id="deletePopup" style="display:none;">
    <ion-icon class="check" name="help-circle-outline"></ion-icon>
    <h2>Are you sure you want to delete this branch?</h2>
    <button class="ok" onclick="deleteBranch()">OK</button>
    <button class="cancel" onclick="closePopup()">Cancel</button>
</div>

<script>
    let deleteId = '';

    // Function to show the confirmation popup
    function confirmDelete(branchId) {
        deleteId = branchId;
        document.getElementById('deletePopup').style.display = 'block';
    }

    // Function to close the confirmation popup
    function closePopup() {
        document.getElementById('deletePopup').style.display = 'none';
        deleteId = '';
    }

    // Function to delete branch
    function deleteBranch() {
        if (deleteId) {
            window.location.href = 'deleteBranch?id=' + deleteId;
        }
    }
</script>

</body>
</html>
