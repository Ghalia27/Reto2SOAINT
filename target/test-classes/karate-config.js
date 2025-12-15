function fn() {
  var config = {};
  // URL base de ServeRest
  config.baseUrl = 'https://serverest.dev';
  karate.configure('ssl', true);
  return config;
}
