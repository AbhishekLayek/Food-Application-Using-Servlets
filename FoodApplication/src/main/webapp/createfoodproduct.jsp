<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Create Food Product</title>
<link href='https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css' rel='stylesheet'>
 <style>
        @import url('https://fonts.googleapis.com/css2?family=Poppins&display=swap');

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'poppins', sans-serif;
        }

        body{
            background: url(Images/exploding-burger-with-vegetables-melted-cheese-black-background-generative-ai.jpg) no-repeat;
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
            width: 500px;
            height: 560px;
            border: 2px solid rgba(255, 255, 255);
            border-radius: 20px;
            backdrop-filter: blur(10px);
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
        	margin-right: 15px;
        }
        .form-box h2{
            color: #fff;
            text-align: center;
            font-size: 32px;
        }
        .input-box{
            position: relative;
            margin: 30px 0;
            width: 400px;
            border-bottom: 2px solid #fff;
        }
        .input-box input, select{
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
        .input-box select{
        	font-size: 12px;
        }
        .input-box select option{
        	color: #000;
        }
        i{
            color: #fff;
            position: absolute;
            top: 4px;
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
            left: 32%;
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
	<div class="container">
        <div class="form-box">
            <form action="createfoodproduct">
            	<div class="formheading">
            		<img src="https://t3.ftcdn.net/jpg/02/41/30/72/360_F_241307210_MjjaJC3SJy2zJZ6B7bKGMRsKQbdwRSze.jpg">
                	<h2>Create Food Product</h2>
            	</div>
                <div class="input-box">
                    <i class='bx bx-food-menu'></i>
                    <label for="name">Food Name</label>
                    <input type="text" id="name" name="name">
                </div>
                <div class="input-box">
                    <i class='bx bx-category'></i>
                    <label for="type">Food Type</label>
                    <select id="type" name="type">
                        <option value="veg">Veg</option>
                        <option value="nonveg">Non Veg</option>
                    </select>
                </div>
                <div class="input-box">
                    <i class='bx bx-info-square'></i>
                    <label for="about">About</label>
                    <input type="text" id="about" name="about">
                </div>
                <div class="input-box">
                    <i class='bx bx-rupee'></i>
                    <label for="price">Price</label>
                    <input type="text" id="price" name="price">
                </div>
                <div class="button">
                    <input type="submit" class="submit" value="Create Food Product">
                    <input type="reset" class="submit cancel" value="Cancel">
                </div>
                <a href="menu.jsp">Dashboard</a>
            </form>
        </div>
    </div>
</body>
</html>