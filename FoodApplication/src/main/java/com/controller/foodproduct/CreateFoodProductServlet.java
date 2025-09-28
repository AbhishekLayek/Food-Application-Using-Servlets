package com.controller.foodproduct;

import java.io.IOException;
import java.util.Arrays;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.dao.FoodDao;
import com.dao.FoodProductDao;
import com.dao.MenuDao;
import com.dao.UserDao;
import com.dto.FoodProduct;
import com.dto.Menu;
import com.dto.User;

@WebServlet("/createfoodproduct")
public class CreateFoodProductServlet extends HttpServlet{
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		User bm= (User)req.getSession().getAttribute("branchmanager");
		
		UserDao userDao=new UserDao();
		User b = userDao.findUserById(bm.getId());
		int menuId = b.getMenu().getId();
		MenuDao menuDao=new MenuDao();
	    Menu menu = menuDao.findMenuById(menuId);
	    
		FoodProduct fp = new FoodProduct();// create the food Product object

		fp.setName(req.getParameter("name"));
		fp.setType(req.getParameter("type"));
		fp.setAbout(req.getParameter("about"));
		fp.setPrice(Double.parseDouble(req.getParameter("price")));
		fp.setAvailability(false);//

		fp.setMenus(Arrays.asList(menu));


		// store the data in database		
		Menu m = menuDao.saveMenu(menu);//save menu
		FoodProductDao foodDao = new FoodProductDao();
		foodDao.createFoodProduct(fp);
		
 	    // find the list of food Product

		Menu menuObject = menuDao.findMenuById(menuId);
		List<FoodProduct> listOfFoodPd = menuObject.getFoodproducts();
	
        //add in sesssion
		req.getSession().setAttribute("listoffp", listOfFoodPd);
		
		// resp.getWriter().print("<h1>Food Product Created Successfully</h1>");
		req.getRequestDispatcher("branchmanagerfpdashboard.jsp").include(req, resp);	
	}
}
