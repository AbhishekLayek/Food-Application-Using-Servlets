<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link href='https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css' rel='stylesheet'>
    <title>SignUp Form</title>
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
            height: 640px;
            border: 2px solid rgba(255, 255, 255);
            border-radius: 20px;
            backdrop-filter: blur(10px);
            display: flex;
            justify-content: center;
            align-items: center;
        }
        .formheading{
        	display: flex;
        	align-items: center;
        }
        .form-box img{
        	height: 50px;
        	border-radius: 100px;
        	margin-right: 15px;
        	margin-left: 56px;
        }
        .form-box h2{
            color: #fff;
            text-align: center;
            font-size: 32px;
        }
        .input-box{
            position: relative;
            margin: 30px 0;
            width: 435px;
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
        .links{
        	margin-top: 15px;
        }
        .group{
            display: flex;
            justify-content: center;
            align-items: center;
            color: #fff;
            font-size: 13px;
            margin-top: 5px;
        }
        .group span a{
        	color: #fff;
            text-decoration: none;
            margin-left: 10px;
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
    </style>
</head>

<body>
    <!--SignUp Form-->
    <div class="container">
        <div class="form-box">
            <form action="userSignup" name="Formfill">
            	<div class="formheading">
            		<img src="https://t3.ftcdn.net/jpg/02/41/30/72/360_F_241307210_MjjaJC3SJy2zJZ6B7bKGMRsKQbdwRSze.jpg">
                	<h2>User Signup</h2>
            	</div>
                <div class="input-box">
                    <i class='bx bxs-user'></i>
                    <label for="name">Username</label>
                    <input type="text" id="name" name="name">
                </div>
                <div class="input-box">
                    <i class='bx bxl-gmail'></i>
                    <label for="email">Email</label>
                    <input type="email" id="email" name="email">
                </div>
                <div class="input-box">
                    <i class='bx bxs-lock'></i>
                    <label for="pass">Password</label>
                    <input type="password" id="pass" name="pass">
                    <i class='bx bx-show toggle-password' id="togglePassword"></i>
                </div>
                <div class="input-box">
                    <i class='bx bxs-user-detail'></i>
                    <label for="role">User Role</label>
                    <select id="role" name="role">
                        <option value="">Select User Role</option>
                        <option value="admin">Admin</option>
                        <option value="branchmanager">Branch Manager</option>
                        <option value="staff">Staff</option>
                    </select>
                </div>
                <div class="button">
                    <input type="submit" class="submit" value="Signup">
                    <input type="reset" class="submit cancel" value="Cancel">
                </div>
                <div class="links">
                	<div class="group">
                		<span>Already Having Account as Admin Or BranchManager ?</span>
                    	<span><a href="userLogin.jsp">Login Now</a></span>
                	</div>
                	<div class="group">
                		<span>Already Having Account as Staff ?</span>
                    	<span><a href="staffLogin.jsp">Login Now</a></span>
                	</div>
                	<div class="group">
                    	<span><a class ="home" href="home.jsp">Go To Home</a></span>
                	</div>
                </div>
            </form>
        </div>
    </div>
    <script>
        const togglePassword = document.querySelector('#togglePassword');
        const password = document.querySelector('#pass');

        togglePassword.addEventListener('click', function () {
            // Toggle the type attribute
            const type = password.getAttribute('type') === 'password' ? 'text' : 'password';
            password.setAttribute('type', type);
            
            // Toggle the eye icon
            this.classList.toggle('bx-show');
            this.classList.toggle('bx-hide');
        });
     </script>
</body>

</html>