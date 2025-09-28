package com.dao;

import java.util.List;

import javax.persistence.EntityManager;
import javax.persistence.EntityManagerFactory;
import javax.persistence.EntityTransaction;
import javax.persistence.Persistence;
import javax.persistence.Query;

import com.dto.User;

public class UserDao {
	private EntityManagerFactory emf = Persistence.createEntityManagerFactory("dev");
	private EntityManager em = emf.createEntityManager();
	private EntityTransaction et = em.getTransaction();
	
	public void saveUser(User user) {
		et.begin();
		em.persist(user);
		et.commit();
	}

	public User findByEmail(String email) {
		
		// Custom Query To Find Record By Email
		
		Query q = em.createQuery("select u from User u where email = ?1");
		q.setParameter(1, email);
		
		List<User> list = q.getResultList();  // list can be empty
		
		if(! list.isEmpty()) {
			return list.get(0);
		}
		else {
			return null;
		}
	}

	public User findUserById(int adminId) {
		
		return em.find(User.class, adminId);
	}
	
	public void updateUser(User user){
		
		et.begin();
		em.merge(user);
		et.commit();
	}
	
	public void deleteUser(User staff) {
	
		et.begin();
		em.remove(staff);
		et.commit();
	}
}
