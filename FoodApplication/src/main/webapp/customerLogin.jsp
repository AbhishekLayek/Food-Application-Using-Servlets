<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Customer Login</title>
<link href='https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css' rel='stylesheet'>
<script type="module" src="https://unpkg.com/ionicons@7.1.0/dist/ionicons/ionicons.esm.js"></script>
<script nomodule src="https://unpkg.com/ionicons@7.1.0/dist/ionicons/ionicons.js"></script>
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Poppins&display=swap');

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'poppins', sans-serif;
        }

        body{
            background: url(Images/hamburger-with-glass-water-side.jpg) no-repeat;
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
            width: 400px;
            height: 550px;
            border: 2px solid rgba(255, 255, 255);
            border-radius: 20px;
            backdrop-filter: blur(8px);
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
        	margin-right: 10px;
        }
        .form-box h2{
            color: #fff;
            text-align: center;
            font-size: 32px;
        }
        .input-box{
            position: relative;
            margin: 30px 0;
            width: 310px;
            border-bottom: 2px solid #fff;
        }
        .input-box input, select{
            width: 100%;
            height: 40px;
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
        .input-box select option{
        	color: #000;
        }
        i{
            color: #fff;
            position: absolute;
            top: 4px;
            left: 0;
        }
        .submit{
            color: #fff;
            background-color: #555;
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
        .group{
            display: flex;
            justify-content: space-between;
            align-items: center;
            font-size: 13px;
        }
        .group span a{
            color: #fff;
            text-decoration: none;
            position: relative;
            top: 15px;
        }
        .group a:hover{
            color: skyblue;
            text-decoration: underline;
        }
        .toggle-password {
        	margin-left: 294px;
            position: absolute;
            right: 0px;
            top: 30px;
            cursor: pointer;
            color: #fff;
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
            color: #00ff00;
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
    </style>
</head>

<body>
    <!-- Customer Login Form -->
    <div class="container">
        <div class="form-box">
            <form action="customerlogin" name="Formfill">
            	<div class="formheading">
            		<img src="https://t3.ftcdn.net/jpg/02/41/30/72/360_F_241307210_MjjaJC3SJy2zJZ6B7bKGMRsKQbdwRSze.jpg">
                	<h2>Customer Login</h2>
            	</div>
                <div class="input-box">
                    <i class='bx bxs-user'></i>
                    <label for="email">Email</label>
                    <input type="email" id="email" name="email">
                </div>
                <div class="input-box">
                    <i class='bx bxs-lock'></i>
                    <label for="pass">Password</label>
                    <input type="password" id="pass" name="pass">
                    <i class='bx bx-show toggle-password' id="togglePassword"></i>
                </div>
                <div class="button">
                    <input type="submit" class="submit" value="LOGIN">
                    <input type="reset" class="submit cancel" value="CANCEL">
                </div>
                <div class="group">
                    <span><a href="#">Forget-Password ?</a></span>
                    <span><a href="customerSignup.jsp">Don't Have An Account ?</a></span>
                </div>
            </form>
        </div>
    </div>
    <!-- Success Popup -->
    <div class="popup" id="successPopup">
    	<ion-icon class="check" name="checkmark-circle-outline"></ion-icon>
        <h2 id="successMessage"></h2>
        <button onclick="closePopup()">OK</button>
    </div>
    
    <!-- Incorrect Password Popup -->
	<div class="popup" id="errorPopup" style="display:none;">
    	<ion-icon class="check" name="alert-circle-outline" style="color:red;"></ion-icon>
    	<h2 id="errorMessage"></h2>
    	<button onclick="closeErrorPopup()">OK</button>
	</div>
	
    <script>
        const togglePassword = document.querySelector('#togglePassword');
        const password = document.querySelector('#pass');

        togglePassword.addEventListener('click', function () {
            const type = password.getAttribute('type') === 'password' ? 'text' : 'password';
            password.setAttribute('type', type);
            this.classList.toggle('bx-show');
            this.classList.toggle('bx-hide');
        });
        
        // Combined window.onload function
        window.onload = function() {
        // Check for the signupSuccess attribute to show success popup
        var signupSuccess = "<%= request.getAttribute("signupSuccess") != null ? request.getAttribute("signupSuccess") : "" %>";
        if (signupSuccess.trim() !== "") {
            var successPopup = document.getElementById('successPopup');
            var successMessage = document.getElementById('successMessage');
            successMessage.textContent = signupSuccess;
            successPopup.style.display = 'block';
        } else {
            document.getElementById('successPopup').style.display = 'none';
        }

        // Check for the errorMessage attribute to show error popup
        var errorMessage = "<%= session.getAttribute("errorMessage") != null ? session.getAttribute("errorMessage") : "" %>";
        	if (errorMessage !== "") {
            	var errorPopup = document.getElementById('errorPopup');
            	var errorMessageElement = document.getElementById('errorMessage');
            	errorMessageElement.textContent = errorMessage;
            	errorPopup.style.display = 'block';
        	}
    	};

    	function closePopup() {
        	document.getElementById('successPopup').style.display = 'none';
    	}

    	function closeErrorPopup() {
       	 	document.getElementById('errorPopup').style.display = 'none';
    	}
     </script>
</body>
</html>
