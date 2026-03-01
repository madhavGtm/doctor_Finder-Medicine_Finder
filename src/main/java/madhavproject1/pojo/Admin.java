package madhavproject1.pojo;

import javax.persistence.Entity;
import javax.persistence.Id;
import javax.persistence.Table;
@Entity
@Table(name="admin_data")
public class Admin 
{
	@Id
	public String email;
	public String address;
	public String contact;
	public String name;
	public Admin() {
		super();
	}
	public Admin(String email, String address, String contact, String name) {
		super();
		this.email = email;
		this.address = address;
		this.contact = contact;
		this.name = name;
	}
	public String getEmail() {
		return email;
	}
	public void setEmail(String email) {
		this.email = email;
	}
	public String getAddress() {
		return address;
	}
	public void setAddress(String address) {
		this.address = address;
	}
	public String getContact() {
		return contact;
	}
	public void setContact(String contact) {
		this.contact = contact;
	}
	public String getName() {
		return name;
	}
	public void setName(String name) {
		this.name = name;
	}
	

}
