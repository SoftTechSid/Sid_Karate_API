package com.qa.apiautomationtc;

import com.intuit.karate.junit5.Karate;
import com.intuit.karate.junit5.Karate.Test;
public class APITestRunner {
	
	
	@Test
	public Karate runTest()
	{
		return Karate.run("TC-4-CRUD").karateEnv("QA").relativeTo(getClass());
	}

	

}
