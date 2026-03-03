class ApiEndPoint {
  ApiEndPoint._();

  // base url
  // static const String baseUrl = 'http://localhost:9005';
  // static const String baseUrl = 'http://192.168.29.227:9005'; // office
  // static const String baseUrl = 'http://10.170.44.167:9005'; // papa
  static const String baseUrl = 'http://192.168.29.227:9005'; // ground floor office


  // Auth endpoints
  static const String login = '/user/login';
  static const String sendOtp = '/otp/send-otp';
  static const String verifyOtp = '/user/login/verify-otp';
  static const String signInGoogle = '/user/auth/google-login';

  //token endpoint
  static const String tokenList = '/tickets/list';
  static String getTokenById(String ticketId) => '/tickets/getTicketById/$ticketId';
  static String getClientListByCompanyId(String companyId) => '/clients/clients/by-company/$companyId';
  static String deleteTokenById(String tokenId) => '/tickets/deleteTicket/$tokenId'; // delete api
  static String updateTokenTokenById(String updateTokenId) => '/tickets/updateTicketDetails/$updateTokenId'; // patch api
  // static String getEmployeeListByClientId(String clientId) => '/clients/client-assignment/managers/$clientId';
  // static String getAssigneesListByClientId(String clientId) => '/clients/client-assignment/employees/$clientId';
  static const String generateToken = '/tickets/createTicket';
  static const String employeeList = '/employee/list';
  static String getTokenByNumber = '/tickets/getTicketByTicketNumber';





  static const String register = '/api/v1/auth/register';
  static const String logout = '/api/v1/auth/logout';
  static const String refreshToken = '/api/v1/auth/refresh-token';
  static const String forgotPassword = '/forgotPassword';
  static const String resetPassword = '/changePassword';

  // User endpoints
  static const String userProfile = '/api/v1/users';
  static String getUserById(String userId) => '/api/v1/users/$userId';
  static String updateUser(String userId) => '/api/v1/users/$userId';
  static String changePassword(String userId) => '/api/v1/users/$userId/change-password';

  // Employee endpoints
  static const String employees = '/api/v1/employees';
  static String getEmployeeById(String employeeId) => '/api/v1/employees/$employeeId';
  static String updateEmployee(String employeeId) => '/api/v1/employees/$employeeId';
  static String deleteEmployee(String employeeId) => '/api/v1/employees/$employeeId';

  // Client endpoints
  static const String clients = '/api/v1/clients';
  static String getClientById(String clientId) => '/api/v1/clients/$clientId';
  static String updateClient(String clientId) => '/api/v1/clients/$clientId';
  static String deleteClient(String clientId) => '/api/v1/clients/$clientId';

  // Project endpoints
  static const String projects = '/api/v1/projects';
  static String getProjectById(String projectId) => '/api/v1/projects/$projectId';
  static String updateProject(String projectId) => '/api/v1/projects/$projectId';
  static String deleteProject(String projectId) => '/api/v1/projects/$projectId';

  // Attendance endpoints
  static const String attendance = '/api/v1/attendance';
  static const String checkIn = '/api/v1/attendance/check-in';
  static const String checkOut = '/api/v1/attendance/check-out';
  static String getAttendanceById(String attendanceId) => '/api/v1/attendance/$attendanceId';

  // Profile endpoints
  static const String profileSettings = '/api/v1/profile/settings';
  static const String privacyPolicy = '/api/v1/profile/privacy-policy';
  static const String termConditions = '/api/v1/profile/term-conditions';
}