package com.dao;

import javax.persistence.EntityManager;
import javax.persistence.EntityManagerFactory;
import javax.persistence.EntityTransaction;
import javax.persistence.Persistence;

import com.dto.Menu;

public class MenuDao {
	private EntityManagerFactory emf = Persistence.createEntityManagerFactory("dev");
	private EntityManager em = emf.createEntityManager();
	private EntityTransaction et = em.getTransaction();
	
	public Menu saveMenu(Menu menu) {
		et.begin();
		Menu m = em.merge(menu);
		et.commit();
		
		return m;
	}
	
	public Menu findMenuById(int id) {
		return em.find(Menu.class, id);
	}
}
