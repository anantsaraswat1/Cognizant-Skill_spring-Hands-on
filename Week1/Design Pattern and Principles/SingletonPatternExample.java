class Logger {

	private static Logger obj;

	private Logger()
	{
		System.out.println("Logger created");
	}

	public static Logger getInstance()
	{
		if(obj==null)
		{
			obj=new Logger();
		}
		return obj;
	}

	public void log(String msg)
	{
		System.out.println("LOG -> "+msg);
	}
}

public class SingletonPatternExample {

	public static void main(String[] args)
	{
		Logger l1=Logger.getInstance();
		Logger l2=Logger.getInstance();

		l1.log("first message");
		l2.log("second message");

		if(l1==l2)
			System.out.println("same instance, singleton working fine");
		else
			System.out.println("different instance, something wrong");
	}
}