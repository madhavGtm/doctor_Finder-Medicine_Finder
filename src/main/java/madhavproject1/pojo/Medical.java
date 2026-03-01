package madhavproject1.pojo;

import javax.persistence.Entity;
import javax.persistence.Id;
import javax.persistence.Table;

@Entity
@Table(name="medical_data")
public class Medical {
	@Id
	private String email;
	private String store;
	private String owner;
	private String license;
	private String address;
	private String contact;
	
	public Medical() {
		super();
	}

	public Medical(String email, String store, String owner, String license, String address, String contact) {
		super();
		this.email = email;
		this.store = store;
		this.owner = owner;
		this.license = license;
		this.address = address;
		this.contact = contact;
	}

	public String getEmail() {
		return email;
	}

	public void setEmail(String email) {
		this.email = email;
	}

	public String getStore() {
		return store;
	}

	public void setStore(String store) {
		this.store = store;
	}

	public String getOwner() {
		return owner;
	}

	public void setOwner(String owner) {
		this.owner = owner;
	}

	public String getLicense() {
		return license;
	}

	public void setLicense(String license) {
		this.license = license;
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
	
	
}
