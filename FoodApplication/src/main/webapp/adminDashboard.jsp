<%@page import="com.dto.Branch"%>
<%@page import="java.util.List"%>
<%@page import="com.dto.User"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Dasboard</title>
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
        	width: 340px;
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
	<!-- Java Code -->
	
	<%
	 	User admin = (User)session.getAttribute("admin");
		
		List<Branch> listOfBranch = (List<Branch>)session.getAttribute("list");
		
		int itemsPerPage = 6; // Number of items to display per page
		int totalBranches = listOfBranch.size(); // Total number of branches
		int totalPages = (int) Math.ceil((double) totalBranches / itemsPerPage); // Total pages required

		// Get the current page from the request, default is 1
		String pageParam = request.getParameter("page");
		int currentPage = (pageParam != null) ? Integer.parseInt(pageParam) : 1;

		// Calculate start and end index for the list of branches
		int start = (currentPage - 1) * itemsPerPage;
		int end = Math.min(start + itemsPerPage, totalBranches);
				
		if(admin != null){
	%>
	
	<!-- HTML Code -->
	<div class="nav">
		<p>ADMIN : <%= admin.getName() %></p>
		<div class="option">
			<a href="home.jsp">Home</a>
			<a href="createbranch.jsp">Add Branch</a>
			<a href="logout">Logout</a>
		</div>
	</div>
	<table>
		<tr>
			<th>S.NO</th>
			<th>Branch Id</th>
			<th>Branch Name</th>
			<th>Branch Address</th>
			<th>Branch Phone Number</th>
			<th>UPDATE</th>
			<th>DELETE</th>
		</tr>
		
		<!-- Java Code -->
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
				<td><a href="updateBranch.jsp?id=<%= b.getId()%>">UPDATE</a></td>  
				<td><a href="#" onclick="confirmDelete('<%= b.getId() %>')">DELETE</a></td>
			</tr>
			
		<% } %>
	</table>
	
	<!-- Popup structure -->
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
        	deleteId = branchId; // Store the branch ID for later use
        	document.getElementById('deletePopup').style.display = 'block'; // Show the popup
    	}

    	// Function to close the confirmation popup
    	function closePopup() {
        	document.getElementById('deletePopup').style.display = 'none'; // Hide the popup
        	deleteId = ''; // Reset the stored branch ID
    	}

    	// Function to perform the actual delete operation
    	function deleteBranch() {
        	if (deleteId) {
            	// Redirect to the delete URL with the branch ID
            	window.location.href = 'deleteBranch?id=' + deleteId;
        	}
    	}
	</script>
	
	<!-- Pagination Links -->
    <div style="text-align:right;">
        <% if (currentPage > 1) { %>
            <a href="adminDashboard.jsp?page=<%= currentPage - 1 %>">Previous</a>
        <% } %>

        <% for (int p = 1; p <= totalPages; p++) { %>
            <a href="adminDashboard.jsp?page=<%= p %>" style="<%= (p == currentPage) ? "font-weight:bold;" : "" %>">
                <%= p %>
            </a>
        <% } %>

        <% if (currentPage < totalPages) { %>
            <a href="adminDashboard.jsp?page=<%= currentPage + 1 %>">Next</a>
        <% } %>
    </div>
    
    <% }
		else{
			request.getRequestDispatcher("userLogin.jsp").include(request, response);
		}
	%>
</body>
</html>