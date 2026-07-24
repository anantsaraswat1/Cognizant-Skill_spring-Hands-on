import java.util.HashMap;

class Product {
	String productId;
	String productName;
	int quantity;
	double price;

	Product(String productId,String productName,int quantity,double price)
	{
		this.productId=productId;
		this.productName=productName;
		this.quantity=quantity;
		this.price=price;
	}

	public String toString()
	{
		return productId+" - "+productName+" - qty:"+quantity+" - price:"+price;
	}
}

public class InventoryManagementSystem {

	static HashMap<String,Product> inventory=new HashMap<>();

	static void addProduct(Product p)
	{
		inventory.put(p.productId,p);
	}

	static void updateProduct(String id,int qty,double price)
	{
		Product p=inventory.get(id);
		if(p!=null)
		{
			p.quantity=qty;
			p.price=price;
		}
		else
		{
			System.out.println("product not found");
		}
	}

	static void deleteProduct(String id)
	{
		inventory.remove(id);
	}

	public static void main(String[] args)
	{
		addProduct(new Product("P1","Keyboard",50,499.0));
		addProduct(new Product("P2","Mouse",100,299.0));
		addProduct(new Product("P3","Monitor",20,7999.0));

		System.out.println("initial inventory:");
		for(Product p:inventory.values())
			System.out.println(p);

		updateProduct("P1",40,449.0);
		deleteProduct("P2");

		System.out.println("\nafter update and delete:");
		for(Product p:inventory.values())
			System.out.println(p);
	}
}