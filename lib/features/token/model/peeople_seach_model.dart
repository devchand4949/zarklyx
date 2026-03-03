
class ReporterAssigneesModel {
  final String id;
  final String firstName;
  final String lastName;
  final String? imageUrl;

  ReporterAssigneesModel({
    required this.id,
    required this.firstName,
    required this.lastName,
    this.imageUrl,
  });

  factory ReporterAssigneesModel.fromJson(Map<String, dynamic> json) {
    return ReporterAssigneesModel(
      id: json['id'] ?? '',
      firstName: json['firstName'] ?? '',
      lastName: json['lastName'] ?? '',
      imageUrl: json['imageUrl'], // API doesn’t send this → stays null
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'firstName': firstName,
      'lastName': lastName,
      'imageUrl': imageUrl,
    };
  }
}


//client models..........................
class ClientModel {
  final String id;
  final String clientFirstName;
  final String clientLastName;

  ClientModel({
    required this.id,
    required this.clientFirstName,
    required this.clientLastName,
  });

  factory ClientModel.fromJson(Map<String, dynamic> json) {
    return ClientModel(
      id: json['id'] ?? '',
      clientFirstName: json['clientfirstName'] ?? '',
      clientLastName: json['clientLastName'] ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
    "id": id,
    "clientfirstName": clientFirstName,
    "clientLastName": clientLastName,
  };
}

class ClientResponseModel {
  final bool success;
  final String message;
  final List<ClientModel> data;

  ClientResponseModel({
    required this.success,
    required this.message,
    required this.data,
  });

  factory ClientResponseModel.fromJson(Map<String, dynamic> json) {
    return ClientResponseModel(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: (json['data'] as List)
          .map((e) => ClientModel.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
    "success": success,
    "message": message,
    "data": data.map((e) => e.toJson()).toList(),
  };
}

class EmployeeModel {
  final String id;
  final String firstName;
  final String lastName;

  EmployeeModel({
    required this.id,
    required this.firstName,
    required this.lastName,
  });

  factory EmployeeModel.fromJson(Map<String, dynamic> json) {

    return EmployeeModel(
      id: json['id'], //   employee id
      firstName: json['user']?['firstName'] ?? '',
      lastName: json['user']?['lastName'] ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
    "id": id,
    "firstName": firstName,
    "lastName": lastName,
  };
}

class EmployeeResponseModel {
  final bool success;
  final String message;
  final List<EmployeeModel> data;

  EmployeeResponseModel({
    required this.success,
    required this.message,
    required this.data,
  });

  factory EmployeeResponseModel.fromJson(Map<String, dynamic> json) {
    return EmployeeResponseModel(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: (json['data'] as List)
          .map((e) => EmployeeModel.fromJson(e))
          .toList(),
    );
  }
}