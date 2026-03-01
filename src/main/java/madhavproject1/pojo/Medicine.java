package madhavproject1.pojo;

import javax.persistence.Entity;
import javax.persistence.Id;
import javax.persistence.Table;

@Entity
@Table(name="medicine_data")
public class Medicine 
{
	@Id
	private int  id;
	private String name;
	private String company;
	private String type;
	private String price;
	private String details;
	private String memail;
	public Medicine() {
		super();
	}
	public Medicine(int id, String name, String company, String type, String price, String details, String memail) {
		super();
		this.id = id;
		this.name = name;
		this.company = company;
		this.type = type;
		this.price = price;
		this.details = details;
		this.memail = memail;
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
	public String getCompany() {
		return company;
	}
	public void setCompany(String company) {
		this.company = company;
	}
	public String getType() {
		return type;
	}
	public void setType(String type) {
		this.type = type;
	}
	public String getPrice() {
		return price;
	}
	public void setPrice(String price) {
		this.price = price;
	}
	public String getDetails() {
		return details;
	}
	public void setDetails(String details) {
		this.details = details;
	}
	public String getMemail() {
		return memail;
	}
	public void setMemail(String memail) {
		this.memail = memail;
	}
	

}
