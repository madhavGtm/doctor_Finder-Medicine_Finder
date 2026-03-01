package madhavproject1.controller;

import java.util.List;

import org.hibernate.Query;
import org.hibernate.SQLQuery;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.Transaction;
import org.hibernate.cfg.Configuration;
import madhavproject1.pojo.Doctor;
public class DoctorController
{
	public int  savedata(Doctor st)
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
	
	   public List<Doctor> FechAll() {
	        List<Doctor> lst = null;
	        try {
	            Configuration cfg = new Configuration();
	            cfg.configure("hibernate.cfg.xml");
	            SessionFactory factory = cfg.buildSessionFactory();
	            Session session = factory.openSession();

	            String sql = "SELECT * FROM doctor_data";
	            SQLQuery query = session.createSQLQuery(sql);
	            query.addEntity(Doctor.class); 

	            lst = query.list();

	            session.close();
	            factory.close();
	        } catch (Exception e) {
	            System.out.println(""+e);
	        }
	        return lst;
	    }
	   public List<Doctor> fetchOne(int id)
	   {
		   Configuration cfg = new Configuration();
           cfg.configure("hibernate.cfg.xml");
           SessionFactory factory = cfg.buildSessionFactory();
           Session session = factory.openSession();

           String sql = "SELECT * FROM doctor_data where id=:a";
           SQLQuery query = session.createSQLQuery(sql);
           query.setParameter("a",id);
           query.addEntity(Doctor.class); 

           List<Doctor> lst = query.list();

           session.close();
           factory.close();
           
           return lst;
	   }
	   public int update(int id,String name,String spec,String time,String mon,String tues,String wed,String thus,String fri,String sat,String sun) 
	   {
		   int n=0;
		   try
		   {
			   Configuration cfg = new Configuration();
	           cfg.configure("hibernate.cfg.xml");
	           SessionFactory factory = cfg.buildSessionFactory();
	           Session session = factory.openSession();
	           Transaction tx= session.beginTransaction();
	           Query query = session.createQuery("Update Doctor set name=:a,spec=:b,time=:c,mon=:d,tues=:e,wed=:f,thus=:g,fri=:h,sat=:i,sun=:j where id=:k");

	          query.setParameter("a", name);
	          query.setParameter("b", spec);
	          query.setParameter("c", time);
	          query.setParameter("d", mon);
	          query.setParameter("e", tues);
	          query.setParameter("f", wed);
	          query.setParameter("g", thus);
	          query.setParameter("h", fri);
	          query.setParameter("i", sat);
	          query.setParameter("j", sun);
	          query.setParameter("k", id);
	          n=query.executeUpdate();
	          tx.commit();
	         
	         session.close();
	         factory.close();
	          
	         
		   }
		   catch (Exception e)
		   {
			System.out.println(""+e);
		}
		   return n;
	   }
	   public int delete(int id)
	   {
		   int n=0;
		   try
		   {
			 Configuration cfg=new Configuration();
			 cfg.configure("hibernate.cfg.xml");
			 SessionFactory factory = cfg.buildSessionFactory();
			 Session session=factory.openSession();
			 Query query=session.createQuery("Delete from Doctor where id=:a ");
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
	   
	   public List<Doctor> fetch(String spec) {
		    Configuration cfg = new Configuration();
		    cfg.configure("hibernate.cfg.xml");
		    SessionFactory factory = cfg.buildSessionFactory();
		    Session session = factory.openSession();

		    String sql = "FROM Doctor where spec=:a";
		    Query<Doctor> query = session.createQuery(sql, Doctor.class);
		    query.setParameter("a", spec);
		    List<Doctor> lst = query.list();
		    session.close();
		    factory.close();

		    return lst;
		}


}

	


