package com.controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.dao.UserDao;
import com.dto.User;

@WebServlet("/userLogin")
public class UserLoginServlet extends HttpServlet{
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		// Query String: http://localhost:8080/FoodApplication/userLogin?email=abhisheklayek57%40gmail.com&pass=123
		
		String email = req.getParameter("email");
		String password = req.getParameter("pass");
		
		// Find By Email:- Check Whether The Email Is Present In The Database Or Not
		UserDao dao = new UserDao();
		User user = dao.findByEmail(email);  // User Object Or Null
		
		// Create Session
		HttpSession hs = req.getSession();
		
		if(user != null) {
			if(user.getPassword().equals(password)) {
				// Login Sucessful
				hs.setAttribute(user.getRole() + "", user);  // admin, branchmanager,staff
				req.getRequestDispatcher(user.getRole() + ".jsp").include(req, resp);
			}
			else {
				
				// Incorrect Password
				hs.setAttribute("errorMessage", "Incorrect Password");
				// Navigate To userLogin.jsp
				req.getRequestDispatcher("userLogin.jsp").include(req, resp);
			}
		}
		else {
			
			// Account Not Found
			resp.getWriter().print("<h1> Account Not Found </h1>");
			// Navigate To userSignup Page
			req.getRequestDispatcher("userSignup.jsp").include(req, resp);
		}
	}
}
