<%@page import="com.dao.BranchDao"%>
<%@page import="com.dao.CustomerDao"%>
<%@page import="com.dto.FoodOrder"%>
<%@page import="com.dto.Branch"%>
<%@page import="com.dto.Customer"%>
<%@page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Order and Payment</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f2f2f2;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
        }

        .container {
            background-color: #ffffff;
            padding: 30px;
            width: 400px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            border-radius: 8px;
        }

        h1 {
            font-size: 24px;
            margin-bottom: 20px;
            text-align: center;
            color: #333;
        }

        .tab {
            display: flex;
            justify-content: space-around;
            margin-bottom: 20px;
            border-bottom: 2px solid #ddd;
        }

        .tab button {
            background-color: transparent;
            color: #333;
            border: none;
            padding: 10px;
            cursor: pointer;
            flex: 1;
            font-weight: bold;
        }

        .tab button.active {
            color: #007bff;
            border-bottom: 3px solid #007bff;
        }

        label {
            font-size: 14px;
            color: #555;
            display: block;
            margin-top: 10px;
        }

        input[type="text"] {
            width: 100%;
            padding: 10px;
            margin-top: 5px;
            border: 1px solid #ddd;
            border-radius: 5px;
        }

        input[readonly] {
            background-color: #f9f9f9;
        }

        .submit-btn {
            background-color: #28a745;
            color: #fff;
            padding: 12px;
            width: 100%;
            border: none;
            border-radius: 5px;
            font-size: 16px;
            cursor: pointer;
            margin-top: 20px;
        }

        .submit-btn:hover {
            background-color: #218838;
        }

        .hidden {
            display: none;
        }
        .card{
        	margin-top: 15px; 
        	display: flex;
        }
    </style>
    <script>
        function showTab(tabName) {
            // Hide all tab contents
            document.querySelectorAll('.tab-content').forEach(function(content) {
                content.classList.add('hidden');
            });
            // Show the selected tab content
            document.getElementById(tabName).classList.remove('hidden');

            // Update active button
            document.querySelectorAll('.tab button').forEach(function(button) {
                button.classList.remove('active');
            });
            document.querySelector(`button[data-tab="${tabName}"]`).classList.add('active');
        }
        
        // Show Order Details tab by default
        window.onload = function() {
            showTab('order-details');
        };
    </script>
</head>
<body>
<%
	Customer customerObject = (Customer) request.getSession().getAttribute("customer");
	Branch b = (Branch) request.getSession().getAttribute("branch");
	FoodOrder f = (FoodOrder) request.getSession().getAttribute("foodorder");
	
	Customer c = new CustomerDao().findCustomerByID(customerObject.getId());
	Branch branch = new BranchDao().findBranchById(b.getId());
%>
    <div class="container">
        <h1>Order and Payment</h1>
        <div class="tab">
            <button data-tab="order-details" onclick="showTab('order-details')" class="active">Order Details</button>
            <button data-tab="payment" onclick="showTab('payment')">Payment</button>
        </div>

        <form action="payment">
            <!-- Order Details Section -->
            <div id="order-details" class="tab-content">
                <label for="id">Customer ID:</label>
                <input type="text" name="id" value="<%=c.getId()%>" readonly>

                <label for="name">Customer Name:</label>
                <input type="text" name="name" value="<%=c.getName()%>" readonly>

                <label for="bid">Branch ID:</label>
                <input type="text" name="bid" value="<%=b.getId()%>" readonly>

                <label for="fid">Food Order ID:</label>
                <input type="text" name="fid" value="<%=f.getId()%>" readonly>
            </div>

            <!-- Payment Section -->
            <div id="payment" class="tab-content hidden">
                <label for="payment">Payment Amount:</label>
                <input type="text" name="payment" value="<%=(double)session.getAttribute("pay") %>">

                <label for="card-holder">Card Holder Name:</label>
                <input type="text" name="card-holder">

                <label for="card-number">Card Number:</label>
                <input type="text" name="card-number" placeholder="**** **** **** ****">
				
				<div class="card">
					<div class="details">
						<label for="expiry">Expiry Date:</label>
                		<input type="text" name="expiry" placeholder="MM/YY" style="width: 45%; margin-right: 10%;">

                		<label for="cvv">CVV:</label>
                		<input type="text" name="cvv" placeholder="***" style="width: 45%;">
					</div>
					<img src="Images/payment_images.jpg" width="300px">
				</div>
            </div>

            <input type="submit" class="submit-btn" value="Submit">
        </form>
    </div>
</body>
</html>
