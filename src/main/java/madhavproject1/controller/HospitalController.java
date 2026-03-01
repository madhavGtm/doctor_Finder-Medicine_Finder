package madhavproject1.controller;

import java.util.List;
import org.hibernate.Query;
import org.hibernate.SQLQuery;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.Transaction;
import org.hibernate.bytecode.enhance.spi.interceptor.SessionAssociableInterceptor;
import org.hibernate.cfg.Configuration;

import javassist.CtNewConstructor;
import madhavproject1.pojo.Doctor;
import madhavproject1.pojo.Hospital;
import madhavproject1.pojo.Login;

public class HospitalController 
{
	public int savedata(Hospital st)
	{
		int n=0;
		try
		{ 
			 Configuration cfg = new Configuration();
	            cfg.configure("hibernate.cfg.xml");
	            SessionFactory factory = cfg.buildSessionFactory();
	            Session session = factory.openSession();

	            Transaction tx = session.beginTransaction();
	            session.save(st);
	            tx.commit();
	            n=1;
	            session.close();
	            factory.close();
			
		}
		catch (Exception e) {
			System.out.print(""+e);
		}
		return n;
		
	}
	public int logindata(Login tr)
    {
        int n = 0;
        try {
            tr.setUsertype("Hospital");

            Configuration cfg = new Configuration();
            cfg.configure("hibernate.cfg.xml");
            SessionFactory factory = cfg.buildSessionFactory();
            Session session = factory.openSession();

            Transaction tx = session.beginTransaction();
            session.save(tr);
            tx.commit();
            n = 1;

            session.close();
            factory.close();
        } 
        catch (Exception e) {
            System.out.println(e);
        }
        return n;
    }
	public List<Hospital> fetchOne(String email)
	{
		Configuration cfg = new Configuration();
	    cfg.configure("hibernate.cfg.xml"); 
	    SessionFactory factory = cfg.buildSessionFactory();
	    Session session = factory.openSession();
	    Query<Hospital> query=session.createQuery("from Hospital where email = :a", Hospital.class);
	    query.setParameter("a", email);
	    
	    List<Hospital> list=query.list();
	    session.close();
	    factory.close();

	    return list; 
	}
	public int delete(String email)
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
			Query query=session.createQuery("delete from Hospital where email=:a");
			Query query1=session.createQuery("delete from Login where email=:b");
			query.setParameter("a", email);
			query1.setParameter("b", email);
			
			int n1=query.executeUpdate();
			int n2=query1.executeUpdate();
			
			tx.commit();
			session.close();
			factory.close();
			
		}
		catch (Exception e) {
			System.out.println(""+e);
		}
		return n;
	}
    public int changepass(String email,String oldpass,String newpass)
    {
    	int n=0;
    	try
    	{
    		n=1;
    		Configuration cfg= new Configuration();
    		cfg.configure("hibernate.cfg.xml");
    		SessionFactory factory = cfg.buildSessionFactory();
    		Session session= factory.openSession();
    		Transaction tx=session.beginTransaction();
    		Query query=session.createQuery("UPDATE Login SET pass=:a where email=:b And pass=:c");
    		query.setParameter("a", newpass);
    		query.setParameter("b", email);
    		query.setParameter("c", oldpass);
    		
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
    public int update(String name, String owner, String address, int contact, String emergency,
		            int non, String operation, String spec, int ac, String email) {
		int n = 0;
		try {
		  Configuration cfg = new Configuration();
		  cfg.configure("hibernate.cfg.xml");
		  SessionFactory factory = cfg.buildSessionFactory();
		  Session session = factory.openSession();
		
		  Transaction tx = session.beginTransaction();
		
		  
		  Query query = session.createQuery(
		      "UPDATE Hospital SET name = :a, owner = :b, address = :c, contact = :d, " +
		      "emergency = :e, nonacbeds = :f, operation = :g, speciality = :h, acbeds = :i " +
		      "WHERE email = :j"
		  );
		 query.setParameter("a", name);
		  query.setParameter("b", owner);
		  query.setParameter("c", address);
		  query.setParameter("d", contact);
		  query.setParameter("e", emergency);
		  query.setParameter("f", non);         
		  query.setParameter("g", operation);
		  query.setParameter("h", spec);
		  query.setParameter("i", ac);
		  query.setParameter("j", email);
		
		  n = query.executeUpdate();
		  tx.commit();
		
		  session.close();
		  factory.close();
		}    catch (Exception e) {
					System.out.println(""+e);
				}
		return n;
   }
    
    public List<String> fetchSpecialities() {
        Configuration cfg = new Configuration();
        cfg.configure("hibernate.cfg.xml");
        SessionFactory factory = cfg.buildSessionFactory();
        Session session = factory.openSession();

        String s1 = "SELECT DISTINCT speciality FROM hospital_data";
        SQLQuery query = session.createSQLQuery(s1);

        List<String> lst = query.list();  

        session.close();
        factory.close();

        return lst;
    }
    
    public List<Hospital> fetch(String spec) {
        Configuration cfg = new Configuration();
        cfg.configure("hibernate.cfg.xml");
        SessionFactory factory = cfg.buildSessionFactory();
        Session session = factory.openSession();

        String sql = "FROM Hospital WHERE speciality = :a";
        Query<Hospital> query = session.createQuery(sql, Hospital.class);
        query.setParameter("a", spec);
        
        List<Hospital> lst = query.list();

        session.close();
        factory.close();

        return lst;
    }
    public List<Hospital> fetchAll()
    {
    	Configuration cfg=new Configuration();
    	cfg.configure("hibernate.cfg.xml");
    	SessionFactory factory=cfg.buildSessionFactory();
    	Session session = factory.openSession();
    	String s1="Select * from hospital_data";
    	SQLQuery query=session.createSQLQuery(s1);
    	query.addEntity(Hospital.class);
    	List<Hospital> lst=query.list();
    	return lst;
    }



}
