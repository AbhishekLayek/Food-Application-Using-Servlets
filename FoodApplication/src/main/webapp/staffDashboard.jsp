<%@page import="com.dto.User"%>
<%@page import="java.util.List"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Staff Dashboard</title>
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
        .nav {
        	display: flex;
        	justify-content: space-between;
        }
        .option {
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
        	width: 350px;
        }
        a {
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
            box-shadow: 0 0 10px #3187A2, 0 0 20px #3187A2;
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
            display: none; /* Initially hidden */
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
        .ok {
        	margin-right: 20px;
        }
</style>
</head>
<body>

<%
    User branchmanager = (User)session.getAttribute("branchmanager");
    List<User> listOfStaff = (List<User>) session.getAttribute("listOfStaff");
    int itemsPerPage = 6;
    int totalStaff = listOfStaff.size();
    int totalPages = (int) Math.ceil((double) totalStaff / itemsPerPage);

    String pageParam = request.getParameter("page");
    int currentPage = (pageParam != null) ? Integer.parseInt(pageParam) : 1;

    int start = (currentPage - 1) * itemsPerPage;
    int end = Math.min(start + itemsPerPage, totalStaff);
%>

<div class="nav">
    <p>Branch Id: <%= branchmanager.getId() %></p>
    <div class="option">
        <a href="createstaff.jsp">Add Staff</a>
        <a href="menu.jsp">Dashboard</a>
        <a href="logout">Logout</a>
    </div>
</div>

<table>
    <tr>
        <th>S.NO</th>
        <th>Staff Id</th>
        <th>Staff Name</th>
        <th>Staff Email</th>
        <th>UPDATE</th>
        <th>DELETE</th>
    </tr>

    <%
        int i = start + 1;
        for (int j = start; j < end; j++) {
            User u = listOfStaff.get(j);
    %>
        <tr>
            <td><%= i++ %></td>
            <td><%= u.getId() %></td>
            <td><%= u.getName() %></td>
            <td><%= u.getEmail() %></td>
            <td><a href="updateStaff.jsp?id=<%= u.getId() %>">UPDATE</a></td>
            <td><a href="#" onclick="confirmDelete('<%= u.getId() %>')">DELETE</a></td>
        </tr>
    <% } %>
</table>

<!-- Delete Confirmation Popup -->
<div class="popup" id="deletePopup">
    <ion-icon class="check" name="help-circle-outline"></ion-icon>
    <h2>Are you sure you want to delete this staff member?</h2>
    <button class="ok" onclick="deleteStaff()">OK</button>
    <button class="cancel" onclick="closePopup()">Cancel</button>
</div>

<script>
    let deleteId = '';

    function confirmDelete(staffId) {
        deleteId = staffId;
        document.getElementById('deletePopup').style.display = 'block';
    }

    function closePopup() {
        document.getElementById('deletePopup').style.display = 'none';
        deleteId = '';
    }

    function deleteStaff() {
        if (deleteId) {
            window.location.href = 'deleteStaff?id=' + deleteId;
        }
    }
</script>

<!-- Pagination Links -->
<div style="text-align:right;">
    <% if (currentPage > 1) { %>
        <a href="staffDashboard.jsp?page=<%= currentPage - 1 %>">Previous</a>
    <% } %>

    <% for (int p = 1; p <= totalPages; p++) { %>
        <a href="staffDashboard.jsp?page=<%= p %>" style="<%= (p == currentPage) ? "font-weight:bold;" : "" %>">
            <%= p %>
        </a>
    <% } %>

    <% if (currentPage < totalPages) { %>
        <a href="staffDashboard.jsp?page=<%= currentPage + 1 %>">Next</a>
    <% } %>
</div>

</body>
</html>
