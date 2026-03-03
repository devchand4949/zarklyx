
import 'dart:io';

import 'package:intl/intl.dart';

/// use for token List....................

class TokenListModel {
  final String id;
  final String ticketNumber;
  final String title;
  final Client client;
  final DateTime displayDate;
  final String priority;
  final String overallStatus;

  TokenListModel({
    required this.id,
    required this.ticketNumber,
    required this.title,
    required this.client,
    required this.displayDate,
    required this.priority,
    required this.overallStatus,
  });

  factory TokenListModel.fromJson(Map<String, dynamic> json) {
    return TokenListModel(
      id: json['id'],
      ticketNumber: json['ticketNumber'],
      title: json['title'],
      client: Client.fromJson(json['client']),
      displayDate: DateTime.parse(json['displayDate']),
      priority: json['priority'],
      overallStatus: json['overallStatus'],
    );
  }

  /// generate token list token me add kar ne ke liye turant ui me dikhe
  factory TokenListModel.fromGenerateToken(GenerateTokenModel model) {
    return TokenListModel(
      id: model.id ?? '',
      ticketNumber: '—', //  backend generate karta hoga, abhi nahi hai
      title: model.title,
      client: Client(
        id: model.clientId,
        businessName: '', //  list me agar name chahiye to backend se chahiye
        email: '',
        contact: '',
      ),
      displayDate: model.scheduleDate,
      priority: model.priority,
      overallStatus: 'Pending', // default, backend sync baad me
    );
  }
}
class PaginationModel {
  final int total;
  final int page;
  final int limit;
  final int totalPages;

  PaginationModel({
    required this.total,
    required this.page,
    required this.limit,
    required this.totalPages,
  });

  factory PaginationModel.fromJson(Map<String, dynamic> json) {
    return PaginationModel(
      total: json['total'],
      page: json['page'],
      limit: json['limit'],
      totalPages: json['totalPages'],
    );
  }
}
class TokenListResponseModel {
  final bool success;
  final String message;
  final TokenListDataModel data;

  TokenListResponseModel({
    required this.success,
    required this.message,
    required this.data,
  });

  factory TokenListResponseModel.fromJson(Map<String, dynamic> json) {
    return TokenListResponseModel(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: TokenListDataModel.fromJson(json['data']),
    );
  }
}
class TokenListDataModel {
  final List<TokenListModel> tickets;
  final PaginationModel pagination;

  TokenListDataModel({
    required this.tickets,
    required this.pagination,
  });

  factory TokenListDataModel.fromJson(Map<String, dynamic> json) {
    return TokenListDataModel(
      tickets: (json['tickets'] as List)
          .map((e) => TokenListModel.fromJson(e))
          .toList(),
      pagination: PaginationModel.fromJson(json['pagination']),
    );
  }
}

// delete token model........................
class DeleteTokenModel {
  final String id;

  DeleteTokenModel({
    required this.id,
  });

  factory DeleteTokenModel.fromJson(Map<String, dynamic> json) {
    return DeleteTokenModel(
      id: json['id'] ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
    "id": id,
  };
}

class DeleteTokenResponseModel {
  final bool success;
  final String message;
  final DeleteTokenModel data;

  DeleteTokenResponseModel({
    required this.success,
    required this.message,
    required this.data,
  });

  factory DeleteTokenResponseModel.fromJson(Map<String, dynamic> json) {
    return DeleteTokenResponseModel(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: DeleteTokenModel.fromJson(json['data']),
    );
  }

  Map<String, dynamic> toJson() => {
    "success": success,
    "message": message,
    "data": data.toJson(),
  };
}


class TicketDetailsResponse {
  final bool success;
  final String message;
  final TicketData data;

  TicketDetailsResponse({
    required this.success,
    required this.message,
    required this.data,
  });

  factory TicketDetailsResponse.fromJson(Map<String, dynamic> json) {
    return TicketDetailsResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: TicketData.fromJson(json['data'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() => {
    "success": success,
    "message": message,
    "data": data.toJson(),
  };
}

class TicketData {
  final String id;
  final String ticketNumber;
  final String companyId;
  final String clientId;
  final String assignedManagerId;
  final String createdByUserId;
  final String title;
  final String description;
  final String priority;
  final String overallStatus;
  final DateTime? expectedDate;
  final DateTime? deliveryDate;
  final bool isMultiAssignee;
  final String? lastHandoverId;
  final bool isActive;
  final bool isDeleted;
  final DateTime? deletedAt;
  final DateTime? completedAt;
  final DateTime createdAt;
  final DateTime updatedAt;
  final Client client;
  final List<Attachment> attachments;
  final List<Assignment> assignments;
  final List<Timeline> timelines;
  final String? label;
  final int? delayDays;

  TicketData({
    required this.id,
    required this.ticketNumber,
    required this.companyId,
    required this.clientId,
    required this.assignedManagerId,
    required this.createdByUserId,
    required this.title,
    required this.description,
    required this.priority,
    required this.overallStatus,
    this.expectedDate,
    this.deliveryDate,
    required this.isMultiAssignee,
    this.lastHandoverId,
    required this.isActive,
    required this.isDeleted,
    this.deletedAt,
    this.completedAt,
    required this.createdAt,
    required this.updatedAt,
    required this.client,
    required this.attachments,
    required this.assignments,
    required this.timelines,
    this.label,
    this.delayDays,
  });

  factory TicketData.fromJson(Map<String, dynamic> json) {
    return TicketData(
      id: json['id'] ?? '',
      ticketNumber: json['ticketNumber'] ?? '',
      companyId: json['companyId'] ?? '',
      clientId: json['clientId'] ?? '',
      assignedManagerId: json['assignedManagerId'] ?? '',
      createdByUserId: json['createdByUserId'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      priority: json['priority'] ?? '',
      overallStatus: json['overallStatus'] ?? '',
      expectedDate: json['expectedDate'] != null
          ? DateTime.parse(json['expectedDate'])
          : null,
      deliveryDate: json['deliveryDate'] != null
          ? DateTime.parse(json['deliveryDate'])
          : null,
      isMultiAssignee: json['isMultiAssignee'] ?? false,
      lastHandoverId: json['lastHandoverId'],
      isActive: json['isActive'] ?? false,
      isDeleted: json['isDeleted'] ?? false,
      deletedAt: json['deletedAt'] != null
          ? DateTime.parse(json['deletedAt'])
          : null,
      completedAt: json['completedAt'] != null
          ? DateTime.parse(json['completedAt'])
          : null,
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
      client: Client.fromJson(json['client'] ?? {}),
      attachments: (json['attachments'] as List? ?? [])
          .map((e) => Attachment.fromJson(e))
          .toList(),
      assignments: (json['assignments'] as List? ?? [])
          .map((e) => Assignment.fromJson(e))
          .toList(),
      timelines: (json['timelines'] as List? ?? [])
          .map((e) => Timeline.fromJson(e))
          .toList(),
      label: json['label'],
      delayDays: json['delayDays'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "ticketNumber": ticketNumber,
      "companyId": companyId,
      "clientId": clientId,
      "assignedManagerId": assignedManagerId,
      "createdByUserId": createdByUserId,
      "title": title,
      "description": description,
      "priority": priority,
      "overallStatus": overallStatus,
      "expectedDate": expectedDate?.toIso8601String(),
      "deliveryDate": deliveryDate?.toIso8601String(),
      "isMultiAssignee": isMultiAssignee,
      "lastHandoverId": lastHandoverId,
      "isActive": isActive,
      "isDeleted": isDeleted,
      "deletedAt": deletedAt?.toIso8601String(),
      "completedAt": completedAt?.toIso8601String(),
      "createdAt": createdAt.toIso8601String(),
      "updatedAt": updatedAt.toIso8601String(),
      "client": client.toJson(),
      "assignments": assignments.map((e) => e.toJson()).toList(),
      "timelines": timelines.map((e) => e.toJson()).toList(),
      "label": label,
      "delayDays": delayDays,
    };
  }
}

class Company {
  final String id;
  final String name;

  Company({
    required this.id,
    required this.name,
  });

  factory Company.fromJson(Map<String, dynamic> json) {
    return Company(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
  };
}

class Client {
  final String id;
  final String businessName;
  final String email;
  final String contact;

  Client({
    required this.id,
    required this.businessName,
    required this.email,
    required this.contact,
  });

  factory Client.fromJson(Map<String, dynamic> json) {
    return Client(
      id: json['id'] ?? '',
      businessName: json['businessName'] ?? '',
      email: json['email'] ?? '',
      contact: json['contact'] ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
    "id": id,
    "businessName": businessName,
    "email": email,
    "contact": contact,
  };
}

class Assignment {
  final String id;
  final String employeeId;
  final String employeeTicketStatus;
  final DateTime createdAt;
  final DateTime updatedAt;
  final Employee employee;
  final AssignedByUser assignedByUser;

  Assignment({
    required this.id,
    required this.employeeId,
    required this.employeeTicketStatus,
    required this.createdAt,
    required this.updatedAt,
    required this.employee,
    required this.assignedByUser,
  });

  factory Assignment.fromJson(Map<String, dynamic> json) {
    return Assignment(
      id: json['id'] ?? '',
      employeeId: json['employeeId'] ?? '',
      employeeTicketStatus: json['employeeTicketStatus'] ?? '',
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
      employee: Employee.fromJson(json['employee'] ?? {}),
      assignedByUser:
      AssignedByUser.fromJson(json['assignedByUser'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() => {
    "id": id,
    "employeeId": employeeId,
    "employeeTicketStatus": employeeTicketStatus,
    "createdAt": createdAt.toIso8601String(),
    "updatedAt": updatedAt.toIso8601String(),
    "employee": employee.toJson(),
    "assignedByUser": assignedByUser.toJson(),
  };
}

class Employee {
  final String id;
  final String? profilePhoto;
  final String designation;
  final String employeeStatus;
  final EmployeeUser user;

  Employee({
    required this.id,
    this.profilePhoto,
    required this.designation,
    required this.employeeStatus,
    required this.user,
  });

  factory Employee.fromJson(Map<String, dynamic> json) {
    return Employee(
      id: json['id'] ?? '',
      profilePhoto: json['profilePhoto'],
      designation: json['designation'] ?? '',
      employeeStatus: json['employeeStatus'] ?? '',
      user: EmployeeUser.fromJson(json['user'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() => {
    "id": id,
    "profilePhoto": profilePhoto,
    "designation": designation,
    "employeeStatus": employeeStatus,
    "user": user.toJson(),
  };
}

class EmployeeUser {
  final String firstName;
  final String lastName;
  final String email;
  final String contact;

  EmployeeUser({
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.contact,
  });

  factory EmployeeUser.fromJson(Map<String, dynamic> json) {
    return EmployeeUser(
      firstName: json['firstName'] ?? '',
      lastName: json['lastName'] ?? '',
      email: json['email'] ?? '',
      contact: json['contact'] ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
    "firstName": firstName,
    "lastName": lastName,
    "email": email,
    "contact": contact,
  };
}

class AssignedByUser {
  final String id;
  final String firstName;
  final String lastName;
  final String email;

  AssignedByUser({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
  });

  factory AssignedByUser.fromJson(Map<String, dynamic> json) {
    return AssignedByUser(
      id: json['id'] ?? '',
      firstName: json['firstName'] ?? '',
      lastName: json['lastName'] ?? '',
      email: json['email'] ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
    "id": id,
    "firstName": firstName,
    "lastName": lastName,
    "email": email,
  };
}

class Timeline {
  final String id;
  final String changedBy;
  final String changeType;
  final String? oldValue;
  final String? newValue;
  final DateTime createdAt;

  Timeline({
    required this.id,
    required this.changedBy,
    required this.changeType,
    this.oldValue,
    this.newValue,
    required this.createdAt,
  });

  factory Timeline.fromJson(Map<String, dynamic> json) {
    return Timeline(
      id: json['id'] ?? '',
      changedBy: json['changedBy'] ?? '',
      changeType: json['changeType'] ?? '',
      oldValue: json['oldValue'],
      newValue: json['newValue'],
      createdAt: DateTime.parse(json['createdAt']),
    );
  }

  Map<String, dynamic> toJson() => {
    "id": id,
    "changedBy": changedBy,
    "changeType": changeType,
    "oldValue": oldValue,
    "newValue": newValue,
    "createdAt": createdAt.toIso8601String(),
  };
}

class Attachment {
  final String id;
  final String attachmentPath;
  final DateTime createdAt;

  Attachment({
    required this.id,
    required this.attachmentPath,
    required this.createdAt,
  });

  factory Attachment.fromJson(Map<String, dynamic> json) {
    return Attachment(
      id: json['id'] ?? '',
      attachmentPath: json['attachmentPath'] ?? '',
      createdAt: DateTime.parse(json['createdAt']),
    );
  }
}

//  new token model...................

class UpdateTokenModel {
  final String id;
  final String? title;
  final List<String>? employeeIds;
  final String? description;
  final List<String>? attachments;
  final DateTime? scheduleDate;
  final String? priority;

  UpdateTokenModel({
    required this.id,
    this.title,
    this.employeeIds,
    this.description,
    this.attachments,
    this.scheduleDate,
    this.priority,
  });

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {"id": id};

    if (title != null) data["title"] = title;
    if (employeeIds != null) data["assignedManagerIds"] = employeeIds;
    if (description != null) data["description"] = description;
    if (attachments != null) data["attachmentPath"] = attachments;
    if (scheduleDate != null) {
      data["expectedDate"] =
          DateFormat('yyyy-MM-dd').format(scheduleDate!);
    }
    if (priority != null) data["priority"] = priority;

    return data;
  }
}

  class GenerateTokenModel {
    final String? id;
    final String companyId;
    final String clientId;
    final String title;
    final List<String> employeeIds;
    // final List<String> assigneeIds;
    final String description;
    final List<String>? attachments;
    final List<File>? attachmentsDocs;
    final DateTime scheduleDate;
    final String priority;

    GenerateTokenModel({
      this.id,
      required this.companyId,
      required this.clientId,
      required this.title,
      required this.employeeIds,
      // required this.assigneeIds,
      required this.description,
      this.attachments,
      this.attachmentsDocs,
      required this.scheduleDate,
      required this.priority,
    });

    factory GenerateTokenModel.fromJson(Map<String, dynamic> json) {
      return GenerateTokenModel(
        id: json['id'] ?? '',
        companyId: json['companyId'] ?? '',
        clientId: json['clientId'] ?? '',
        title: json['title'] ?? '',
        employeeIds: List<String>.from(json['assignedManagerIds'] ?? []),
        // assigneeIds: List<String>.from(json['assignedEmployeeIds'] ?? []),
        description: json['description'] ?? '',
        attachments: json['attachmentPath'] != null
            ? List<String>.from(json['attachmentPath'])
            : null,
        scheduleDate: DateFormat('yyyy-MM-dd').parse(json['expectedDate']),
        priority: json['priority'] ?? '',
      );
    }

    Map<String, dynamic> toJson() {
      return {
        "id":id,
        "companyId": companyId,
        "clientId": clientId,
        "title": title,
        "assignedManagerIds": employeeIds,
        // "assignedEmployeeIds": assigneeIds,
        "description": description,
        "attachmentPath": attachments,
        "expectedDate":  DateFormat('yyyy-MM-dd').format(scheduleDate),
        "priority": priority,
      };
    }
  }

class GenerateTokenResponseModel {
  final bool success;
  final String message;
  final GenerateTokenModel data;

  GenerateTokenResponseModel({
    required this.success,
    required this.message,
    required this.data,
  });

  factory GenerateTokenResponseModel.fromJson(Map<String, dynamic> json) {
    return GenerateTokenResponseModel(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: GenerateTokenModel.fromJson(json['data'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() => {
    "success": success,
    "message": message,
    "data": data.toJson()
  };
}

