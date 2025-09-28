<%@page import="com.dto.User"%>
<%@page import="com.dto.Branch"%>
<%@page import="com.dao.BranchDao"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" 
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link href='https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css' rel='stylesheet'>
    <title>Update Branch</title>
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Poppins&display=swap');

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'poppins', sans-serif;
        }

        body{
            background: url(Images/createbranch_background.jpg) no-repeat;
            background-position: center;
            background-size: cover;
            min-height: 100vh;
            width: 100%;
        }
        .container{
           display: flex;
           flex-direction: column;
           justify-content: center;
           align-items: center;
           min-height: 100vh;
        }
        .form-box{
            position: relative;
            width: 450px;
            height: 500px;
            border: 2px solid rgba(255, 255, 255);
            border-radius: 20px;
            backdrop-filter: blur(20px);
            display: flex;
            justify-content: center;
            align-items: center;
        }
        .formheading{
        	display: flex;
        }
        .form-box img{
        	height: 50px;
        	border-radius: 100px;
        	margin-right: 20px;
        }
        .form-box h2{
            color: #fff;
            text-align: center;
            font-size: 32px;
        }
        .input-box{
            position: relative;
            margin: 20px 0;
            width: 350px;
            border-bottom: 2px solid #fff;
        }
        .input-box input{
            width: 100%;
            height: 32px;
            background: transparent;
            border: none;
            outline: none;
            padding: 0 20px 0 5px;
            color: #fff;
            font-size: 16px;
        }
        .input-box label{
        	color: #fff;
        	margin-left: 25px;
        }
        i{
            color: #fff;
            position: absolute;
            left: 0;
        }
        .submit{
            background-color: #555;
            color: #fff;
            height: 40px;
            width: 50%;
            border-radius: 5px;
            outline: none;
            border: none;
            font-size: 17px;
            cursor: pointer;
            box-shadow: 3px 0 10px rgba(0, 0, 0);
        }
        .submit:hover{
        	background-color: rgb(34, 235, 34);
            box-shadow: 0 0 20px rgb(34, 235, 34), 0 0 40px rgb(34, 235, 34), 0 0 60px rgb(34, 235, 34);
            transition: 0.3s ease;
        }
        .button{
            display: flex;
        }
        .button input{
        	font-weight: 500;
        }
        .cancel{
            margin-left: 15px;
        }
        .cancel:hover{
        	background-color: rgb(249, 72, 72);
            box-shadow: 0 0 20px rgb(235, 72, 72), 0 0 40px rgb(235, 72, 72), 0 0 60px rgb(235, 72, 72);
            transition: 0.3s ease;
        }
        a {
            color: white; /* Text color */
            text-decoration: none;
            font-weight: bold;
            margin-top: 15px;
            padding: 10px 20px;
            border: 2px solid #3187A2; /* Blue border */
            border-radius: 5px;
            position: relative;
            left: 22%;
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
		int branchId = Integer.parseInt(request.getParameter("id"));
	
		// Fetch Branch Based On Id
		BranchDao dao = new BranchDao();
		Branch branch = dao.findBranchById(branchId);
		
		User admin = (User)session.getAttribute("admin"); 
		if(admin != null){
	%>
	
    <!--Create Branch Form-->
    <div class="container">
        <div class="form-box">
            <form action="updatebranch">
            	<div class="formheading">
            		<img src="https://t3.ftcdn.net/jpg/02/41/30/72/360_F_241307210_MjjaJC3SJy2zJZ6B7bKGMRsKQbdwRSze.jpg">
                	<h2>Update Branch</h2>
            	</div>
            	<div class="input-box">
                    <i class='bx bxs-buildings'></i>
                    <label for="branchid">Branch Id</label>
                    <input type="text" id="branchid" name="id" value="<%= branch.getId() %>" readonly="readonly">
                </div>
                <div class="input-box">
                    <i class='bx bxs-buildings'></i>
                    <label for="branchname">Branch Name</label>
                    <input type="text" id="branchname" name="bn" value="<%= branch.getBranchname() %>">
                </div>
                <div class="input-box">
                    <i class='bx bxs-map'></i>
                    <label for="address">Address</label>
                    <input type="text" id="address" name="address" value="<%= branch.getAddress() %>">
                </div>
                <div class="input-box">
                    <i class='bx bxs-phone'></i>
                    <label for="mob">Phone Number</label>
                    <input type="tel" id="mob" name="mob" value="<%= branch.getPhonenumber() %>">
                </div>
                <div class="button">
                    <input type="submit" class="submit" value="Update Branch">
                    <input type="reset" class="submit cancel" value="Cancel">
                </div>
                <a href="adminDashboard.jsp">Admin Dashboard</a>
            </form>
        </div>
    </div>
    <%
		}
		else{
			request.getRequestDispatcher("userLogin.jsp").include(request, response);
		}
    %>
</body>

</html>
