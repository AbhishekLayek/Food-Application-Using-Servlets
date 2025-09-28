package com.controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.dao.UserDao;
import com.dto.User;

@WebServlet("/userSignup")
public class UserSignupServlet extends HttpServlet{
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		// Query String:-  http://localhost:8080/FoodApplication/?name=ABHISHEK+LAYEK&email=abhisheklayek57%40gmail.com&pass=1519&role=Admin
		
		String name = req.getParameter("name");
		String email = req.getParameter("email");
		String password = req.getParameter("pass");
		String role = req.getParameter("role");
		
		
		// Push The Data Inside The Database
		
		// Create Object Of User (Entity Class)
		
		User user = new User();
		
		user.setName(name);
		user.setEmail(email);
		user.setPassword(password);
		user.setRole(role);
		
		// Save The Object In Database
		
		UserDao dao = new UserDao();
		dao.saveUser(user);
		
		// Set the role attribute for the JSP
	    req.setAttribute("role", role);
	    
	    req.setAttribute("signupSuccess", true);  // Set attribute to indicate success
		
	    // After Signup Navigate To Login Page
		req.getRequestDispatcher("userLogin.jsp").include(req, resp);
	}
}
