<%@page import="com.dto.User"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link href='https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css' rel='stylesheet'>
    <title>Admin Page</title>
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap');

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Poppins', sans-serif;
        }

        body {
            background: url('Images/createbranch_background.jpg') no-repeat center center/cover;
            position: relative;
            min-height: 100vh;
        }
        body::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: rgba(0, 0, 0, 0.6);
            z-index: 1;
        }

        header,
        main {
            position: relative;
            z-index: 2;
        }

        nav {
            height: 10vh;
            color: #fff;
            display: flex;
        	justify-content: space-between;
            align-items: center;
            padding: 0 20px;
            background-color: rgba(0, 0, 0, 0.2);
        }

        .heading p {
            font-size: 20px;
            font-weight: 500;
        }
        .home{
        	margin-right: 10px;
        }
        .content {
            height: 90vh;
            display: flex;
            justify-content: space-around;
            align-items: center;
            gap: 20px;
            flex-wrap: wrap;
        }

        .options {
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            background: linear-gradient(135deg, #1e90ff, #4169e1);
            color: #fff;
            height: 15vh;
            width: 13vw;
            border: none;
            border-radius: 8px;
            font-size: 20px;
            font-weight: 600;
            text-decoration: none;
            box-shadow: 0 10px 20px rgba(0, 0, 0, 0.2);
            cursor: pointer;
            transition: all 0.3s ease;
        }

        .options i {
            font-size: 3rem;
            margin-bottom: 10px;
        }

        .options button {
            background: none;
            border: none;
            color: white;
            font-size: 20px;
            cursor: pointer;
        }

        .options:hover {
            background: linear-gradient(135deg, #1c86ee, #3b5998);
            transform: translateY(-10px) scale(1.05);
            box-shadow: 0 15px 30px rgba(0, 0, 0, 0.3);
        }

        .options:active {
            transform: translateY(-5px) scale(1.02);
            box-shadow: 0 10px 20px rgba(0, 0, 0, 0.2);
        }
         a {
            color: white; /* Text color */
            text-decoration: none;
            font-weight: bold;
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
	<%  User admin = (User)session.getAttribute("admin"); 
		if(admin != null){
	%>
    <header>
        <nav>
            <div class="heading">
                <p>Admin Name - <%= admin.getName() %></p>
            </div>
            <div>
            	<a href="home.jsp" class="home">Home</a>
				<a href="logout">Logout</a>
            </div>
        </nav>
    </header>
    <main>
        <div class="content">
         	<a class="options" href="createbranch.jsp">
            	<i class='bx bx-building-house'></i>
            	<button>Add Branch</button>
           	</a>
            <a class="options" href="findAllBranch">
                <i class='bx bx-search-alt-2'></i>
                <button>Find All Branch</button>
            </a>
        </div>
    </main>
    
    <% }
		else{
			request.getRequestDispatcher("userLogin.jsp").include(request, response);
		}
	%>
    
</body>

</html>