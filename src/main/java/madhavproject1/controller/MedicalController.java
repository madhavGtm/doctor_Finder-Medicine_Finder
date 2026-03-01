package madhavproject1.controller;

import java.util.List;

import org.hibernate.Query;
import org.hibernate.SQLQuery;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.Transaction;
import org.hibernate.cfg.Configuration;

import madhavproject1.pojo.Login;
import madhavproject1.pojo.Medical;

public class MedicalController 
{
	public int savedata(Medical st)
	{
		int n=0;
		try
		{
			n=1;
			Configuration cfg=new Configuration();
			cfg.configure("hibernate.cfg.xml");
			SessionFactory factory=cfg.buildSessionFactory();
			Session session = factory.openSession();
			Transaction tx = session.beginTransaction();
			session.save(st);
			tx.commit();
			
			session.close();
			factory.close();
			
		}
		catch (Exception e) {
			System.out.println(""+e);
		}
		return n;
	}
	public int data(Login tr)
	{
		int n=0;
		try
		{
			n=1;
			tr.setUsertype("Medical");
			Configuration cfg=new Configuration();
			cfg.configure("hibernate.cfg.xml");
			SessionFactory factory=cfg.buildSessionFactory();
			Session session = factory.openSession();
			Transaction tx = session.beginTransaction();
			session.save(tr);
			tx.commit();
			
			session.close();
			factory.close();
			
		}
		catch (Exception e) {
			System.out.println(""+e);
		}
		return n;
	}
	public List <Medical> fetchAll()
	{
		Configuration cfg=new Configuration();
		cfg.configure("hibernate.cfg.xml");
		SessionFactory factory=cfg.buildSessionFactory();
		Session session=factory.openSession();
		String s1="Select * from medical_data";
		SQLQuery query=session.createSQLQuery(s1);
		query.addEntity(Medical.class);
		List<Medical> lst=query.list();
		return lst;
		
	}
	public List <Medical> fetchOne(String email)
	{
		Configuration cfg=new Configuration();
		cfg.configure("hibernate.cfg.xml");
		SessionFactory factory=cfg.buildSessionFactory();
		Session session=factory.openSession();
		String s1="Select * from medical_data Where email=:a";
		SQLQuery query=session.createSQLQuery(s1);
		query.setParameter("a", email);
		query.addEntity(Medical.class);
		List<Medical> lst=query.list();
		return lst;
		
	}
	public int update(String email,String owner,String address,String lic,String contact,String store)
	{
		int n=0;
		try
		{
			n=1;
			Configuration cfg=new Configuration();
			cfg.configure("hibernate.cfg.xml");
			SessionFactory factory=cfg.buildSessionFactory();
			Session session=factory.openSession();
			Transaction tx=session.beginTransaction();
			Query query=session.createQuery("update Medical set store=:a,owner=:b,address=:c,license=:d,contact=:e where email=:f");
			query.setParameter("a", store);
			query.setParameter("b", owner);
			query.setParameter("c", address);
			query.setParameter("d", lic);
			query.setParameter("e", contact);
			query.setParameter("f", email);
			n=query.executeUpdate();
			tx.commit();
			session.close();
			factory.close();
			
		}
		catch (Exception e) {
			
		}
		return n;
		
	}
	public int changePass(String email,String pass,String newpass)
	{
		int n=0;
		try
		{
			Configuration cfg=new Configuration();
			cfg.configure("hibernate.cfg.xml");
			SessionFactory factory=cfg.buildSessionFactory();
			Session session= factory.openSession();
			Transaction tx= session.beginTransaction();
			Query query=session.createQuery("update Login set pass=:a where email=:b and pass=:c");
		     query.setParameter("a", newpass);
		     query.setParameter("b", email);
		     query.setParameter("c", pass);
		     n=query.executeUpdate();
		     tx.commit();
		     session.close();
		     factory.close();
		}
		catch (Exception e) {
			System.out.println(""+e);
		}
		return n;
	}
	public int delete(String email)
	{
		int n=0;
		try 
		{
			n=1;
			Configuration cfg=new Configuration();
			cfg.configure("hibernate.cfg.xml");
			SessionFactory factory=cfg.buildSessionFactory();
			Session session=factory.openSession();
			Query query=session.createQuery("Delete from Medical where email=:a");
			Query query1=session.createQuery("Delete from Login where email=:b");
			query.setParameter("a", email);
			query1.setParameter("b", email);
			Transaction tx=session.beginTransaction();
			int n1=query.executeUpdate();
			int n2=query1.executeUpdate();
			tx.commit();
			session.close();
			factory.close();
			
		}
		catch (Exception e) {
			
		}
		return n;
	}
	public List<String> fetchmedical()
	{
		Configuration cfg=new Configuration();
		cfg.configure("hibernate.cfg.xml");
		SessionFactory factory=cfg.buildSessionFactory();
		Session session = factory.openSession();
		String s1="SELECT  DISTINCT name From medicine_data";
		SQLQuery query = session.createSQLQuery(s1);
		List<String> lst=query.list();
		session.close();
		factory.close();
		return lst;
	}
	
	
}
