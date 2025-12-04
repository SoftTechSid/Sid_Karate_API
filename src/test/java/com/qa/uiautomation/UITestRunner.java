package com.qa.uiautomation;

import com.intuit.karate.junit5.Karate;
import com.intuit.karate.junit5.Karate.Test;

public class UITestRunner {
	
	@Test
	public Karate runTest()
	{
		return Karate.run("Orangehrm").relativeTo(getClass());
	}

}
