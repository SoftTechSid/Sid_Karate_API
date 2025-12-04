package com.qa.apiautomationtc;

import com.intuit.karate.junit5.Karate;
import com.intuit.karate.junit5.Karate.Test;

public class SlbTestBoxRunner {

	
	@Test
	public Karate runTest()
	{
		return Karate.run("GetToken").relativeTo(getClass());
	}
	
	
}
