interface Document {
	void open();
}

class WordDocument implements Document {
	public void open()
	{
		System.out.println("opening word document");
	}
}

class PdfDocument implements Document {
	public void open()
	{
		System.out.println("opening pdf document");
	}
}

class ExcelDocument implements Document {
	public void open()
	{
		System.out.println("opening excel document");
	}
}

abstract class DocumentFactory {
	abstract Document createDocument();
}

class WordFactory extends DocumentFactory {
	Document createDocument()
	{
		return new WordDocument();
	}
}

class PdfFactory extends DocumentFactory {
	Document createDocument()
	{
		return new PdfDocument();
	}
}

class ExcelFactory extends DocumentFactory {
	Document createDocument()
	{
		return new ExcelDocument();
	}
}

public class FactoryMethodPatternExample {

	public static void main(String[] args)
	{
		DocumentFactory factory;

		factory=new WordFactory();
		Document doc1=factory.createDocument();
		doc1.open();

		factory=new PdfFactory();
		Document doc2=factory.createDocument();
		doc2.open();

		factory=new ExcelFactory();
		Document doc3=factory.createDocument();
		doc3.open();
	}
}