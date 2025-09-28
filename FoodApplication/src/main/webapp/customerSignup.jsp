<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Customer Signup</title>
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
        body {
            background: url(Images/hamburger-with-glass-water-side.jpg) no-repeat;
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
            width: 400px;
            height: 580px;
            border: 2px solid rgba(255, 255, 255);
            border-radius: 20px;
            backdrop-filter: blur(8px);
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
            margin-right: 10px;
        }
        .form-box h2 {
            color: #fff;
            text-align: center;
            font-size: 32px;
        }
        .input-box {
            position: relative;
            margin: 20px 0;
            width: 338px;
            border-bottom: 2px solid #fff;
        }
        .input-box input {
            width: 100%;
            height: 40px;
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
        }
        .submit {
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
    <div class="container">
        <div class="form-box">
            <form action="customersignup" name="Formfill">
                <div class="formheading">
                    <img src="https://t3.ftcdn.net/jpg/02/41/30/72/360_F_241307210_MjjaJC3SJy2zJZ6B7bKGMRsKQbdwRSze.jpg">
                    <h2>Customer Signup</h2>
                </div>
                <div class="input-box">
                    <i class='bx bxs-user'></i>
                    <label for="name">Name</label>
                    <input type="text" id="name" name="name">
                </div>
                <div class="input-box">
                    <i class='bx bxs-envelope'></i>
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
                    <i class='bx bxs-phone'></i>
                    <label for="mob">Mobile</label>
                    <input type="tel" id="mob" name="mob">
                </div>
                <div class="input-box">
                    <i class='bx bxs-map'></i>
                    <label for="address">Address</label>
                    <input type="text" id="address" name="address">
                </div>
                <div class="button">
                    <input type="submit" class="submit" value="SIGNUP">
                    <input type="reset" class="submit cancel" value="CANCEL">
                </div>
            </form>
        </div>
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
    </script>
</body>
</html>
