package madhavproject1.controller;

import java.util.List;

import org.hibernate.Query;
import org.hibernate.SQLQuery;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.Transaction;
import org.hibernate.cfg.Configuration;

import madhavproject1.pojo.Medical;
import madhavproject1.pojo.Medicine;

public class MedicineController 
{
	public int savedata(Medicine st)
	{
		int n=0;
		try
		{
			n=1;
			Configuration cfg=new Configuration();
			cfg.configure("hibernate.cfg.xml");
			SessionFactory factory = cfg.buildSessionFactory();
			Session session=factory.openSession();
			Transaction tx=session.beginTransaction();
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
	public List <Medicine> fetchOne(String email)
	{
		Configuration cfg=new Configuration();
		cfg.configure("hibernate.cfg.xml");
		SessionFactory factory = cfg.buildSessionFactory();
		Session session = factory.openSession();
		Query<Medicine> query=session.createQuery("from Medicine where email=:a" , Medicine.class);
		query.setParameter("a",email);
		List<Medicine> lst=query.list();
		  session.close();
		  factory.close();
		return lst;
	}
	public int update(int id,String name,String type,String company,String details,String price)
	{
		int n=0;
		try
		{
			n=1;
			Configuration cfg=new Configuration();
			cfg.configure("hibernate.cfg.xml");
			SessionFactory factory = cfg.buildSessionFactory();
			Session session = factory.openSession();
			Transaction tx=session.beginTransaction();
			Query query=session.createQuery("Update  from Medicine set name=:a,company=:b,type=:c,details=:d,price=:e where id=:f");
			query.setParameter("a", name);
			query.setParameter("b", company);
			query.setParameter("c", type);
			query.setParameter("d", details);
			query.setParameter("e", price);
			query.setParameter("f", id);
			n=query.executeUpdate();
			tx.commit();
			session.close();
			factory.close();
			
		}
		catch (Exception e) {
			// TODO: handle exception
		}
		return n;
	}
	public List <Medicine> fetchID(int id)
	{
		Configuration cfg=new Configuration();
		cfg.configure("hibernate.cfg.xml");
		SessionFactory factory = cfg.buildSessionFactory();
		Session session = factory.openSession();
		Query<Medicine> query=session.createQuery("from Medicine where id=:a" , Medicine.class);
		query.setParameter("a",id);
		List<Medicine> lst=query.list();
		  session.close();
		  factory.close();
		return lst;
	}
	public int delete(int id)
	{
		int n=0;
		try 
		{
			n=1;
			Configuration cfg=new Configuration();
			cfg.configure("hibernate.cfg.xml");
			SessionFactory factory=cfg.buildSessionFactory();
			Session session=factory.openSession();
			Query query=session.createQuery("Delete from Medicine where id=:a");
			query.setParameter("a", id);
			Transaction tx=session.beginTransaction();
			n=query.executeUpdate();
			tx.commit();
			session.close();
			factory.close();
			
		}
		catch (Exception e) {
			
		}
		return n;
	}
	public List <Medicine> fetchAll()
	{
		Configuration cfg=new Configuration();
		cfg.configure("hibernate.cfg.xml");
		SessionFactory factory = cfg.buildSessionFactory();
		Session session = factory.openSession();
		SQLQuery<Medicine> query=session.createSQLQuery("Select * From medicine_data");
		query.addEntity(Medicine.class);
		List<Medicine> lst=query.list();
		  session.close();
		  factory.close();
		return lst;
	}
	
}
