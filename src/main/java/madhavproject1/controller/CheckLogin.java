package madhavproject1.controller;

import java.util.List;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.Transaction;
import org.hibernate.cfg.Configuration;
import org.hibernate.query.Query;

import madhavproject1.pojo.Login;

public class CheckLogin {

    public List<Login> login(String email, String pass) {
        List<Login> lst = null; 

        try {
            
            Configuration cfg = new Configuration();
            cfg.configure("hibernate.cfg.xml");

            SessionFactory factory = cfg.buildSessionFactory();
            Session session = factory.openSession();

            
            Query<Login> query = session.createQuery("FROM Login WHERE email = :e AND pass = :p",  Login.class);
            query.setParameter("e", email);
            query.setParameter("p", pass);

            
            lst = query.list();

            session.close();
            factory.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return lst;
    }
}
