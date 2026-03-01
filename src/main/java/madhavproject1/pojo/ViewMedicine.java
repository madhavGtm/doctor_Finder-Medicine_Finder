package madhavproject1.pojo;

import javax.persistence.Entity;
import javax.persistence.Id;

@Entity
public class ViewMedicine 
{
	@Id
	private int id;
	
	private String address;
	private String contact;
	private String email;
	private String owner;
	private String store;
	private String company;
	private String details;
	private String name;
	private String price;
	private String type;
	public ViewMedicine() {
		super();
	}
	public ViewMedicine(String address, String contact, String email, String owner, String store, String company,
			String details, int id, String name, String price, String type) {
		super();
		this.address = address;
		this.contact = contact;
		this.email = email;
		this.owner = owner;
		this.store = store;
		this.company = company;
		this.details = details;
		this.id = id;
		this.name = name;
		this.price = price;
		this.type = type;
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
	public String getEmail() {
		return email;
	}
	public void setEmail(String email) {
		this.email = email;
	}
	public String getOwner() {
		return owner;
	}
	public void setOwner(String owner) {
		this.owner = owner;
	}
	public String getStore() {
		return store;
	}
	public void setStore(String store) {
		this.store = store;
	}
	public String getCompany() {
		return company;
	}
	public void setCompany(String company) {
		this.company = company;
	}
	public String getDetails() {
		return details;
	}
	public void setDetails(String details) {
		this.details = details;
	}
	public int getId() {
		return id;
	}
	public void setId(int id) {
		this.id = id;
	}
	public String getName() {
		return name;
	}
	public void setName(String name) {
		this.name = name;
	}
	public String getPrice() {
		return price;
	}
	public void setPrice(String price) {
		this.price = price;
	}
	public String getType() {
		return type;
	}
	public void setType(String type) {
		this.type = type;
	}
	
}
