package madhavproject1.pojo;

import javax.persistence.Entity;
import javax.persistence.Id;
import javax.persistence.Table;
@Entity
@Table(name="doctor_data")
public class Doctor 
{
	@Id
	private int id;
	private String name;
	private String spec;
	private String time;
	private String  mon;
	private String tues;
	private String wed;
	private String thus;
	private String fri;
	private String sat;
	private String sun;
	public Doctor() {
		super();
	}
	public Doctor(int id, String name, String spec, String time, String mon, String tues, String wed, String thus,
			String fri, String sat, String sun) {
		super();
		this.id = id;
		this.name = name;
		this.spec = spec;
		this.time = time;
		this.mon = mon;
		this.tues = tues;
		this.wed = wed;
		this.thus = thus;
		this.fri = fri;
		this.sat = sat;
		this.sun = sun;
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
	public String getSpec() {
		return spec;
	}
	public void setSpec(String spec) {
		this.spec = spec;
	}
	public String getTime() {
		return time;
	}
	public void setTime(String time) {
		this.time = time;
	}
	public String getMon() {
		return mon;
	}
	public void setMon(String mon) {
		this.mon = mon;
	}
	public String getTues() {
		return tues;
	}
	public void setTues(String tues) {
		this.tues = tues;
	}
	public String getWed() {
		return wed;
	}
	public void setWed(String wed) {
		this.wed = wed;
	}
	public String getThus() {
		return thus;
	}
	public void setThus(String thus) {
		this.thus = thus;
	}
	public String getFri() {
		return fri;
	}
	public void setFri(String fri) {
		this.fri = fri;
	}
	public String getSat() {
		return sat;
	}
	public void setSat(String sat) {
		this.sat = sat;
	}
	public String getSun() {
		return sun;
	}
	public void setSun(String sun) {
		this.sun = sun;
	}
	
	
	
}
