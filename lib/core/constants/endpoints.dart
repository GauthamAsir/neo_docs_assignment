class Endpoints {

  Endpoints._();

  static const baseUrl = 'https://nd-assignment.azurewebsites.net/api/';
  /// TODO Add the bearer token removing it as uploading project code to github
  static const token = 'TODO';

  static const int receiveTimeout = 15000;
  static const int connectionTimeout = 30000;

  static const riskRanges = 'get-ranges';
}