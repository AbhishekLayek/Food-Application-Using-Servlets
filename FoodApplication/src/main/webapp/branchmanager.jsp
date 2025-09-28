<%@page import="com.dao.BranchDao"%>
<%@page import="com.dto.Branch"%>
<%@page import="java.util.List"%>
<%@page import="com.dto.User"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Branch Manager Page</title>
<!-- Include ionicons and styles similar to adminDashboard.jsp -->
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
        color: white;
        text-decoration: none;
        font-weight: bold;
        margin-right: 10px;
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
        User branchmanager = (User)session.getAttribute("branchmanager");
    %>
    
    <!-- HTML Code -->
    <div class="nav">
        <p>Branch Manager : <%= branchmanager.getName() %></p>
        <div class="option">
        	<a href="home.jsp">Home</a>
            <a href="logout">Logout</a>
        </div>
    </div>
    
    <%
    	List<Branch> list = branchmanager.getBranchs();
    	int id = 0;
    	
    	// Pagination logic
    	List<Branch> listOfBranch;
    	if(list.isEmpty()){
        	BranchDao dao = new BranchDao();
        	listOfBranch = dao.findAllBranch();
   

    	int itemsPerPage = 6; // Number of items to display per page
    	int totalBranches = listOfBranch.size(); // Total number of branches
    	int totalPages = (int) Math.ceil((double) totalBranches / itemsPerPage); // Total pages required

    	// Get the current page from the request, default is 1
    	String pageParam = request.getParameter("page");
    	int currentPage = (pageParam != null) ? Integer.parseInt(pageParam) : 1;

    	// Calculate start and end index for the list of branches
    	int start = (currentPage - 1) * itemsPerPage;
    	int end = Math.min(start + itemsPerPage, totalBranches);
    %>

    <table>
        <tr>
            <th>S.NO</th>
            <th>Branch Id</th>
            <th>Branch Name</th>
            <th>Branch Address</th>
            <th>Branch Phone Number</th>
            <th>Take Branch</th>
        </tr>

        <!-- Java Code for displaying branches -->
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
                    <td><a href="takeBranchAsBranchManager?id=<%= b.getId()%>">TAKE</a></td>
                </tr>
        <% } %>
    </table>

    <!-- Pagination Links -->
    <div style="text-align:right;">
        <% if (currentPage > 1) { %>
            <a href="branchmanager.jsp?page=<%= currentPage - 1 %>">Previous</a>
        <% } %>

        <% for (int p = 1; p <= totalPages; p++) { %>
            <a href="branchmanager.jsp?page=<%= p %>" style="<%= (p == currentPage) ? "font-weight:bold;" : "" %>">
                <%= p %>
            </a>
        <% } %>

        <% if (currentPage < totalPages) { %>
            <a href="branchmanager.jsp?page=<%= currentPage + 1 %>">Next</a>
        <% } %>
    </div>

    <%
        }
        // If the branch manager has already taken a branch, show the branch ID
        else{
            for(Branch b : list) {
                for(User u : b.getUsers()) {
                    if(u.getId() == branchmanager.getId()) {
                        id = b.getId();
                    }
                }
            }
    %>
    	<div class="menu">
    		<h1 class="branchinfo">Your Branch Id Is <%=id %></h1>
    		<a class="createmenu" href="createMenu?id=<%=id %>">Create Menu</a>
    	</div>
    	
    <%
        }
    %>
</body>
</html>
