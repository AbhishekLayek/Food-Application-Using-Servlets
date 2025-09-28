<%@page import="com.dto.Item"%>
<%@page import="java.time.LocalDateTime"%>
<%@page import="java.sql.Date"%>
<%@page import="com.dto.FoodOrder"%>
<%@page import="com.dao.BranchDao"%>
<%@page import="com.dao.CustomerDao"%>
<%@page import="com.dto.Customer"%>
<%@page import="com.dto.Branch"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Reciept</title>
<style>
    body {
        font-family: 'Arial', sans-serif;
        background-color: #f4f7f9;
        margin: 0;
        padding: 20px;
        display: flex;
        justify-content: center;
    }

    .receipt-container {
        background-color: white;
        padding: 20px;
        max-width: 600px;
        border-radius: 10px;
        box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
    }

    h1 {
        text-align: center;
        font-size: 24px;
        margin-bottom: 20px;
    }

    .logo {
        display: block;
        margin: 0 auto;
        margin-bottom: 20px;
    }

    p {
        font-size: 14px;
        color: #333;
    }

    .order-details {
        margin: 20px 0;
    }

    table {
        width: 100%;
        border-collapse: collapse;
        margin-bottom: 20px;
    }

    th, td {
        padding: 10px;
        border-bottom: 1px solid #e9ecef;
        text-align: left;
    }

    th {
        background-color: #f8f9fa;
        font-size: 14px;
        color: #555;
    }

    td {
        font-size: 14px;
        color: #333;
    }

    .total {
        text-align: right;
        margin-top: 20px;
        font-size: 18px;
        font-weight: bold;
    }

    .pay-button {
        display: inline-block;
        background-color: #007bff;
        color: white;
        padding: 10px 20px;
        border-radius: 5px;
        text-decoration: none;
        text-align: center;
    }

    .footer {
        margin-top: 30px;
        text-align: center;
        font-size: 12px;
        color: #777;
    }

    .green-box {
        background-color: #28a745;
        padding: 20px;
        color: white;
        text-align: center;
        margin-top: 30px;
        border-radius: 5px;
    }

    .green-box a {
        color: white;
        font-weight: bold;
        text-decoration: none;
    }

    .green-box button {
        background-color: white;
        color: #28a745;
        border: none;
        padding: 10px 15px;
        border-radius: 5px;
        margin: 10px;
    }
</style>
</head>
<body>

<%

Customer customerObject = (Customer) request.getSession().getAttribute("customer");
Branch b = (Branch) request.getSession().getAttribute("branch");
FoodOrder f = (FoodOrder) request.getSession().getAttribute("foodorder");
Customer c=new CustomerDao().findCustomerByID(customerObject.getId());
Branch branch=new BranchDao().findBranchById(b.getId());

%>

<div class="receipt-container">
    <h1>Thanks For Your Order!</h1>
    <p>Order ID: <%= f.getId() %></p>
    <p>Order Date: <%= LocalDateTime.now().toLocalDate() %></p>
    <p>Customer Name: <%= c.getName() %></p>
    <p>Order Time: <%= f.getOrdertime() %></p>

    <table>
        <thead>
            <tr>
                <th>#</th>
                <th>Item Name</th>
                <th>Quantity</th>
                <th>Total</th>
            </tr>
        </thead>
        <tbody>
            <%
            int i1=1;
            double sum=0.0;
            for(Item i : f.getItems()) {
            %>
            <tr>
                <td><%= i1++ %></td>
                <td><%= i.getProductName() %></td>
                <td><%= i.getQuantity() %></td>
                <td>&#8377; <%= i.getPrice() %></td>
                <% sum += i.getPrice(); %>
            </tr>
            <% } %>
        </tbody>
    </table>

    <p class="total">Total (with 18% GST): &#8377; <%= sum + (sum * 0.18) %></p>

    <a href="customerpayment.jsp" class="pay-button">PAY</a>
	<% session.setAttribute("pay",(sum+(sum*0.18))); %>
	<% session.setAttribute("orderitems", f.getItems()); %>
    <div class="green-box">
        <p>Share your unique URL with friends and get a &#8377; 50 credit:</p>
        <a href="#">short.url/12345</a>
        <div>
            <button>Share on Facebook</button>
            <button>Share on Twitter</button>
        </div>
    </div>

    <div class="footer">
        <p>Thanks for being a great customer!</p>
        <p><%= b.getAddress() %></p>
    </div>
</div>
</body>
</html>