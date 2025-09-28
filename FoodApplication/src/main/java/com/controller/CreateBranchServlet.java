package com.controller;

import java.io.IOException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.dao.BranchDao;
import com.dao.UserDao;
import com.dto.Branch;
import com.dto.User;

@WebServlet("/createbranch")
public class CreateBranchServlet extends HttpServlet{
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		HttpSession hs = req.getSession();
		
		User admin = (User)hs.getAttribute("admin");
		
		if(admin != null) {
			// Query String: http://localhost:8080/FoodApplication/createbranch?bn=Kolkata&address=Salt+Lake+Sector+v&mob=9432101523
			
			String branchName = req.getParameter("bn");
			String address = req.getParameter("address");
			long phoneNumber = Long.parseLong(req.getParameter("mob"));
			
			// Create Object For Branch Entity Class
			Branch b = new Branch();
			
			b.setBranchname(branchName);
			b.setAddress(address);
			b.setPhonenumber(phoneNumber);
			b.setStatus(false);
			
			b.setUsers(Arrays.asList(admin)); // Mapping
			
			UserDao userDao = new UserDao();
			BranchDao branchDao = new BranchDao();
			
			// Save The Data
			branchDao.createBranch(b);
			
			// Find The Admin Id
			int adminId = admin.getId();
			
			// Find The  Admin Object By Id
			User u = userDao.findUserById(adminId);
			
			// Find All The Branch List For The Admin
			List<Branch> list = u.getBranchs();
			
			// Store The List In Session
			req.getSession().setAttribute("list", list);
			
			// Navigate To Admin Dashboard
			req.getRequestDispatcher("adminDashboard.jsp").include(req, resp);
			
		}
		else {
			
			// Do Login First, Navigate To userLogin.jsp Page
			req.getRequestDispatcher("userLogin.jsp").include(req, resp);
		}
	}
}
