package com.controller.menu;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.dao.MenuDao;
import com.dao.UserDao;
import com.dto.Menu;
import com.dto.User;

@WebServlet("/createMenu")
public class CreateMenu extends HttpServlet{
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
	    User branchmanager = (User)req.getSession().getAttribute("branchmanager");
	    
	    if(branchmanager != null) {
	    	
	    	int branchManagerId = Integer.parseInt(req.getParameter("id"));
			System.out.println(branchManagerId);
			
			UserDao userDao = new UserDao();
			User bm = userDao.findUserById(branchManagerId);
			
			if(bm.getMenu() == null) {
				Menu menu = new Menu();
				
				// Mapping
				menu.setUser(bm);
				
				MenuDao menuDao = new MenuDao();
				
				Menu m = menuDao.saveMenu(menu);
				
				req.getSession().setAttribute("menu", m);
				
				// resp.getWriter().print("<h1> Menu Created Sucessfully</h1>");
				req.getRequestDispatcher("menu.jsp").include(req, resp);
			}
			else {
				req.getSession().setAttribute("menu", bm.getMenu());
				// resp.getWriter().print("<h1> Menu Already Created</h1>");
				req.getRequestDispatcher("menu.jsp").include(req, resp);
			}
	    }
	    else {
			req.getRequestDispatcher("userLogin.jsp").include(req, resp);
		}
	}
}
