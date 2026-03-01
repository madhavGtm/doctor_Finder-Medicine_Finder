package madhavproject1.controller;

import java.util.List;

import org.hibernate.SQLQuery;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.cfg.Configuration;

import madhavproject1.pojo.ViewMedicine;

public class View_Medicine 
{
	public List<ViewMedicine> fetch(String name)
	{
		Configuration cfg=new Configuration();
		cfg.configure("hibernate.cfg.xml");
		SessionFactory factory=cfg.buildSessionFactory();
		Session session=factory.openSession();
		String s1="Select * from medicine";
		SQLQuery query=session.createSQLQuery(s1);
		query.addEntity(ViewMedicine.class);
		List<ViewMedicine> lst=query.list();
		session.close();
		factory.close();
		
		return lst;
	}

}
