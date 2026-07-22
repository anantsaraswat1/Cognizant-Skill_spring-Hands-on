
package com.example;

import org.junit.Before;
import org.junit.After;
import org.junit.Test;
import static org.junit.Assert.assertEquals;

public class CalculatorAAATest {
	Calculator calc;

	@Before
	public void setUp() { calc = new Calculator(); }

	@After
	public void tearDown() { calc = null; }

	@Test
	public void testAdd()
	{
		int result = calc.add(10,5);
		assertEquals(15,result);
	}

	@Test
	public void testSubtract()
	{
		int result = calc.subtract(10,5);
		assertEquals(5,result);
	}
}