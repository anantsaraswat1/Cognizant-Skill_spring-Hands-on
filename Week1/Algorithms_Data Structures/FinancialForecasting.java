import java.util.HashMap;

public class FinancialForecasting {

	static HashMap<Integer,Double> cache=new HashMap<>();

	static double futureValue(double presentValue,double growthRate,int years)
	{
		if(years==0)
			return presentValue;

		if(cache.containsKey(years))
			return cache.get(years);

		double val=futureValue(presentValue,growthRate,years-1)*(1+growthRate);

		cache.put(years,val);
		return val;
	}

	public static void main(String[] args)
	{
		double presentValue=100000;
		double growthRate=0.08;
		int years=10;

		double result=futureValue(presentValue,growthRate,years);

		System.out.println("present value: "+presentValue);
		System.out.println("growth rate: "+growthRate);
		System.out.println("value after "+years+" years: "+result);
	}
}