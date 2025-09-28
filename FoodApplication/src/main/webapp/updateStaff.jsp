<%@page import="com.dto.User"%>
<%@page import="com.dao.UserDao"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="ISO-8859-1">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link href='https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css' rel='stylesheet'>
    <title>Update Staff</title>
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Poppins&display=swap');

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'poppins', sans-serif;
        }

        body {
            background: url(Images/createbranch_background.jpg) no-repeat;
            background-position: center;
            background-size: cover;
            min-height: 100vh;
            width: 100%;
        }

        .container {
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
        }

        .form-box {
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

        .formheading {
            display: flex;
        }

        .form-box img {
            height: 50px;
            border-radius: 100px;
            margin-right: 20px;
        }

        .form-box h2 {
            color: #fff;
            text-align: center;
            font-size: 32px;
        }

        .input-box {
            position: relative;
            margin: 20px 0;
            width: 350px;
            border-bottom: 2px solid #fff;
        }

        .input-box input {
            width: 100%;
            height: 32px;
            background: transparent;
            border: none;
            outline: none;
            padding: 0 20px 0 5px;
            color: #fff;
            font-size: 16px;
        }

        .input-box label {
            color: #fff;
            margin-left: 25px;
        }

        i {
            color: #fff;
            position: absolute;
            top: 4px;
            left: 0;
        }

        .submit {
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

        .submit:hover {
            background-color: rgb(34, 235, 34);
            box-shadow: 0 0 20px rgb(34, 235, 34), 0 0 40px rgb(34, 235, 34), 0 0 60px rgb(34, 235, 34);
            transition: 0.3s ease;
        }

        .button {
            display: flex;
        }

        .button input {
            font-weight: 500;
        }

        .cancel {
            margin-left: 15px;
        }

        .cancel:hover {
            background-color: rgb(249, 72, 72);
            box-shadow: 0 0 20px rgb(235, 72, 72), 0 0 40px rgb(235, 72, 72), 0 0 60px rgb(235, 72, 72);
            transition: 0.3s ease;
        }

        .options {
            margin-top: 15px;
        }

        a {
            color: white;
            text-decoration: none;
            font-weight: 500;
            margin-top: 10px;
            margin-right: 10px;
            padding: 8px 15px;
            border: 2px solid #3187A2;
            border-radius: 5px;
            position: relative;
            left: 31%;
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
    <div class="container">
        <div class="form-box">
            <form action="updatestaff">
                <div class="formheading">
                    <img src="https://t3.ftcdn.net/jpg/02/41/30/72/360_F_241307210_MjjaJC3SJy2zJZ6B7bKGMRsKQbdwRSze.jpg">
                    <h2>Update Staff</h2>
                </div>

                <% int staffId = Integer.parseInt(request.getParameter("id"));
                   UserDao userDao = new UserDao();
                   User staff = userDao.findUserById(staffId);
                %>

                <div class="input-box">
                    <i class='bx bxs-id-card'></i>
                    <label for="id">ID</label>
                    <input type="text" id="id" name="id" value="<%= staff.getId() %>" readonly="readonly">
                </div>

                <div class="input-box">
                    <i class='bx bxs-user'></i>
                    <label for="name">Staff Name</label>
                    <input type="text" id="name" name="name" value="<%= staff.getName() %>">
                </div>

                <div class="input-box">
                    <i class='bx bxs-envelope'></i>
                    <label for="email">Email</label>
                    <input type="email" id="email" name="email" value="<%= staff.getEmail() %>">
                </div>

                <div class="button">
                    <input type="submit" class="submit" value="Update Staff">
                    <input type="reset" class="submit cancel" value="Cancel">
                </div>
                <div class="options">
                    <a href="menu.jsp">Dashboard</a>
                </div>
            </form>
        </div>
    </div>
</body>

</html>
