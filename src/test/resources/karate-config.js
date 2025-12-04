function fn() {
  var env = karate.env; // get system property 'karate.env'
  karate.log('karate.env system property is:', env);

  if (!env) {
    env = 'QA'; // Default environment
  }

  var config = {
    BaseURL: '',
    AuthToken:'',
    contentType: '',
    request: ''
  };

  if (env === 'dev') {
    // Add dev-specific configurations here
  } 
  else if (env === 'QA') {
    config.BaseURL = 'https://reqres.in';
    config.AuthToken = { 'x-api-key': 'reqres-free-v1' };
  } 
  else if (env === 'e2e') {
    // Add e2e-specific configurations here
  } 
  else if (env === 'prod') {
    // Add prod-specific configurations here
  } 
  else if (env === 'test') { // Default configuration
    config.BaseURL = 'https://api.box.com/';
    config.AuthToken = 'KAkZ6Dtgps4BfwAd9XM4rBdOdpHdAuJ6';
  }

  return config;
}
