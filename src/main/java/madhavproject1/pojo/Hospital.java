package madhavproject1.pojo;

import javax.persistence.Entity;
import javax.persistence.Id;
import javax.persistence.Table;

@Entity
@Table(name="hospital_data")
public class Hospital 
{
	@Id
	private String email;
	private String hname;
	private String owner;
	private String address;
	private int contact;
	private String speciality;
	private String emergency;
	private String operation;
	private int acbeds;
	private int nonacbeds;
	public Hospital() {
		super();
	}
	public Hospital(String email, String hname, String owner, String address, int contact, String speciality,
			String emergency, String operation, int acbeds, int nonacbeds) {
		super();
		this.email = email;
		this.hname = hname;
		this.owner = owner;
		this.address = address;
		this.contact = contact;
		this.speciality = speciality;
		this.emergency = emergency;
		this.operation = operation;
		this.acbeds = acbeds;
		this.nonacbeds = nonacbeds;
	}
	public String getEmail() {
		return email;
	}
	public void setEmail(String email) {
		this.email = email;
	}
	public String getName() {
		return hname;
	}
	public void setName(String hname) {
		this.hname = hname;
	}
	public String getOwner() {
		return owner;
	}
	public void setOwner(String owner) {
		this.owner = owner;
	}
	public String getAddress() {
		return address;
	}
	public void setAddress(String address) {
		this.address = address;
	}
	public int getContact() {
		return contact;
	}
	public void setContact(int contact) {
		this.contact = contact;
	}
	public String getSpeciality() {
		return speciality;
	}
	public void setSpeciality(String speciality) {
		this.speciality = speciality;
	}
	public String getEmergency() {
		return emergency;
	}
	public void setEmergency(String emergency) {
		this.emergency = emergency;
	}
	public String getOperation() {
		return operation;
	}
	public void setOperation(String operation) {
		this.operation = operation;
	}
	public int getAcbeds() {
		return acbeds;
	}
	public void setAcbeds(int acbeds) {
		this.acbeds = acbeds;
	}
	public int getNonacbeds() {
		return nonacbeds;
	}
	public void setNonacbeds(int nonacbeds) {
		this.nonacbeds = nonacbeds;
	}
	
	

}
