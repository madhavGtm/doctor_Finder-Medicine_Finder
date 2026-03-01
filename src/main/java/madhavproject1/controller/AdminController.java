package madhavproject1.controller;

import java.util.List;

import org.hibernate.Query;
import org.hibernate.SQLQuery;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.Transaction;
import org.hibernate.cfg.Configuration;

import madhavproject1.pojo.Admin;
import madhavproject1.pojo.Login;

public class AdminController 
{
    
    public int savedata(Admin st)
    {
        int n = 0;
        try {
            Configuration cfg = new Configuration();
            cfg.configure("hibernate.cfg.xml");
            SessionFactory factory = cfg.buildSessionFactory();
            Session session = factory.openSession();

            Transaction tx = session.beginTransaction();
            session.save(st);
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

   
    public int logindata(Login tr)
    {
        int n = 0;
        try {
        	
            tr.setUsertype("Admin");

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

  
    public List<Admin> fetchAll()
    {
        Configuration cfg = new Configuration();
        cfg.configure("hibernate.cfg.xml");
        SessionFactory factory = cfg.buildSessionFactory();
        Session session = factory.openSession();

        String sql = "SELECT * FROM admin_data";
        SQLQuery query = session.createSQLQuery(sql);
        query.addEntity(Admin.class);
        List<Admin> lst = query.list();

        session.close();
        factory.close();

        return lst;
    }

  
    public int changePass(String email, String oldpass, String newpass)
    {
        int n = 0;
        try {
            Configuration cfg = new Configuration();
            cfg.configure("hibernate.cfg.xml");
            SessionFactory factory = cfg.buildSessionFactory();
            Session session = factory.openSession();

            Transaction tx = session.beginTransaction();

            Query query = session.createQuery("UPDATE Login SET pass = :newPass WHERE email = :email AND pass =:oldPass");
            query.setParameter("newPass", newpass);
            query.setParameter("email", email);
            query.setParameter("oldPass", oldpass);

            n = query.executeUpdate(); 
            tx.commit();

            session.close();
            factory.close();
        } 
        catch (Exception e) {
            System.out.println("Error: " + e);
        }
        return n;
    }
    public List<Admin> FetchOne(String email)
    {
    	Configuration cfg=new Configuration();
    	cfg.configure("hibernate.cfg.xml");
    	SessionFactory factory = cfg.buildSessionFactory();
    	Session session = factory.openSession();
    	Query<Admin> query=session.createQuery("From Admin where email=:e", Admin.class);
    	query.setParameter("e", email);
    	List<Admin> lst=query.list();
    	 session.close();
 	    factory.close();

		return lst;
    	
    }
}
