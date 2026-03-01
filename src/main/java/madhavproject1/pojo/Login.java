package madhavproject1.pojo;

import javax.persistence.Entity;
import javax.persistence.Id;
import javax.persistence.Table;
@Entity
@Table(name="login_data")
public class Login 
{
     @Id
     private String pass;
     private String usertype;
	private String email;
	
	public Login() {
		super();
	}
	public Login(String usertype, String email, String pass) {
		super();
		this.usertype = usertype;
		this.email = email;
		this.pass = pass;
	}
	public String getUsertype() {
		return usertype;
	}
	public void setUsertype(String usertype) {
		this.usertype = usertype;
	}
	public String getEmail() {
		return email;
	}
	public void setEmail(String email) {
		this.email = email;
	}
	public String getPass() {
		return pass;
	}
	public void setPass(String pass) {
		this.pass = pass;
	}
	
	

}
