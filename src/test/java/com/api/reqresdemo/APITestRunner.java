package com.api.reqresdemo;

import com.intuit.karate.junit5.Karate;
import com.intuit.karate.junit5.Karate.Test;
public class APITestRunner {
	
	
	@Test
	public Karate runTest()
	{
		return Karate.run("TC-1-Crud").karateEnv("QA").relativeTo(getClass());
	}

	

}
