<%@page import="com.dto.Branch"%>
<%@page import="com.dto.FoodProduct"%>
<%@page import="java.util.List"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Menu</title>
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
        width: 220px;
        display: flex;
        justify-content: space-between;
       }
       p {
            font-size: 20px;
            font-weight: 500;
            margin-bottom: 20px;
            text-shadow: 1px 1px 2px rgba(0, 0, 0, 0.7);
        }
    h1 {
        font-size: 28px;
        text-align: center;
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
    input[type="checkbox"], input[type="text"] {
        background-color: rgba(255, 255, 255, 0.2);
        border: 1px solid #3187A2;
        color: #fff;
        padding: 8px;
        border-radius: 4px;
        text-align: center;
        transition: background-color 0.3s, color 0.3s;
    }
    input[type="checkbox"]:hover, input[type="text"]:hover {
        background-color: rgba(255, 255, 255, 0.4);
    }
    input[type="submit"], input[type="reset"] {
        color: white;
        font-weight: bold;
        padding: 10px 20px;
        border: 2px solid #3187A2;
        border-radius: 5px;
        background-color: transparent;
        cursor: pointer;
        transition: background-color 0.4s, color 0.4s, box-shadow 0.4s;
    }
    input[type="submit"]:hover, input[type="reset"]:hover {
        background-color: #3187A2;
        box-shadow: 0 0 10px #3187A2, 0 0 20px #3187A2;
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
</style>
</head>
<body>

<%
    Branch b = (Branch)session.getAttribute("branch");
    List<FoodProduct> list = (List<FoodProduct>) session.getAttribute("listoffp");

    int itemsPerPage = 6;
    int totalItems = list.size();
    int totalPages = (int) Math.ceil((double) totalItems / itemsPerPage);
    String pageParam = request.getParameter("page");
    int currentPage = (pageParam != null) ? Integer.parseInt(pageParam) : 1;
    int start = (currentPage - 1) * itemsPerPage;
    int end = Math.min(start + itemsPerPage, totalItems);
%>
<div class="nav">
    <p>Branch : <%= b.getBranchname() %></p>
    <div class="option">
        <a href="customerDashboard.jsp">Dashboard</a>
        <a href="logout">Logout</a>
    </div>
</div>
<h1>Menu List</h1>

<form action="foodorder">
    <table border="2px">
        <tr>
            <th>SNO</th>
            <th>FP_ID</th>
            <th>FP_NAME</th>
            <th>FP_AVAILABILITY</th>
            <th>FP_ABOUT</th>
            <th>FP_PRICE</th>
            <th>FP_TYPE</th>
            <th>ORDER</th>
            <th>QUANTITY</th>
        </tr>

        <%
            int i = start + 1;
            for (int j = start; j < end; j++) {
                FoodProduct f = list.get(j);
                if (f.isAvailability()) {
        %>
        <tr>
            <td><%= i++ %></td>
            <td><%= f.getId() %></td>
            <td><%= f.getName() %></td>
            <td><%= f.isAvailability() %></td>
            <td><%= f.getAbout() %></td>
            <td><%= f.getPrice() %></td>
            <td><%= f.getType() %></td>
            <td><input type="checkbox" name="fp" value="<%= f.getId() %>"></td>
            <td><input type="text" name="quantity" value="0"></td>
        </tr>
        <% 
                }
            }
        %>
    </table>
    <input type="submit" value="ORDER">
    <input type="reset" value="CANCEL">
</form>

<!-- Pagination Links -->
<div style="text-align:right; margin-top: 20px;">
    <% if (currentPage > 1) { %>
        <a href="customerview.jsp?page=<%= currentPage - 1 %>">Previous</a>
    <% } %>

    <% for (int p = 1; p <= totalPages; p++) { %>
        <a href="customerview.jsp?page=<%= p %>" style="<%= (p == currentPage) ? "font-weight:bold;" : "" %>">
            <%= p %>
        </a>
    <% } %>

    <% if (currentPage < totalPages) { %>
        <a href="customerview.jsp?page=<%= currentPage + 1 %>">Next</a>
    <% } %>
</div>

</body>
</html>
