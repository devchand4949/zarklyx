import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:jarkly/config/api_endpoints.dart';
import 'package:jarkly/core/errors/exception.dart';
import 'package:jarkly/core/network/dio_client.dart';
import 'package:jarkly/features/token/model/peeople_seach_model.dart';
import 'package:jarkly/features/token/model/token_model.dart';
import 'package:jarkly/features/token/token_repository.dart';

class TokenRepositoryImpl extends TokenRepository{
  final DioClient apiService;
  TokenRepositoryImpl(this.apiService);

  @override
  Future filterApply() async{

  }


  @override
  Future sortApply() {
    // TODO: implement sortApply
    throw UnimplementedError();
  }

  @override
  Future<TicketDetailsResponse> loadIndexToken({required String tokenId})async {
    try {
      final response = await apiService.dio.get(
          ApiEndPoint.getTokenById(tokenId)
      );

      final data = TicketDetailsResponse.fromJson(response.data);

      //  Backend-level failure (password wrong)
      if (!data.success) {
        throw AuthException(message: data.message);
      }

      return data;
    } on DioException catch (e) {
      print('STATUS: ${e.response?.statusCode}');
      print('DATA: ${e.response?.data}');
      print('ERROR: ${e.message}');
      if (e.response != null && e.response?.data != null) {
        final statusCode = e.response!.statusCode;
        final msg = e.response?.data['message'];


        throw ServerException(message: msg ?? "fail fetch specific token",statusCode:statusCode );
      }

      throw NoInternetException();
    }
  }

  @override
  Future<TokenListResponseModel> loadTokenList({ int page = 1, int limit = 8,Map<String, dynamic>? filters,}) async {
    try {

      final queryParams = {
        "page": page,
        "limit": limit,
        ...?filters,
      };

      final response = await apiService.dio.get(
        ApiEndPoint.tokenList,
        queryParameters: queryParams,
      );

      final parsed = TokenListResponseModel.fromJson(response.data);

      return parsed;
    } on DioException catch (e) {
      if (e.response?.data != null) {
        throw ServerException(
          message: e.response?.data['message'] ?? "Failed to load tokens",
          statusCode: e.response?.statusCode,
        );
      }
      throw NoInternetException();
    }
  }

  @override
  Future<List<EmployeeModel>> loadEmployeeList()async {
    try {
      final response = await apiService.dio.get(
          ApiEndPoint.employeeList
      );

      final result = EmployeeResponseModel.fromJson(response.data);

      //  Backend-level failure (password wrong)
      if (!result.success) {
        throw AuthException(message: result.message);
      }

      return result.data;
    } on DioException catch (e) {
      print('STATUS: ${e.response?.statusCode}');
      print('DATA: ${e.response?.data}');
      print('ERROR: ${e.message}');
      if (e.response != null && e.response?.data != null) {
        final statusCode = e.response!.statusCode;
        final msg = e.response?.data['message'];


        throw ServerException(message: msg ?? "fail fetch specific token",statusCode:statusCode );
      }

      throw NoInternetException();
    }
  }

  @override
  Future<List<ClientModel>> loadClientList({required String companyId})async {
    try {
      final response = await apiService.dio.get(
          ApiEndPoint.getClientListByCompanyId(companyId)
      );

      final result = ClientResponseModel.fromJson(response.data);

      //  Backend-level failure (password wrong)
      if (!result.success) {
        throw AuthException(message: result.message);
      }

      return result.data;
    } on DioException catch (e) {
      print('STATUS: ${e.response?.statusCode}');
      print('DATA: ${e.response?.data}');
      print('ERROR: ${e.message}');
      if (e.response != null && e.response?.data != null) {
        final statusCode = e.response!.statusCode;
        final msg = e.response?.data['message'];


        throw ServerException(message: msg ?? "fail fetch specific token",statusCode:statusCode );
      }

      throw NoInternetException();
    }
  }

  @override
  Future<GenerateTokenModel> generateToken({required GenerateTokenModel generateTokenModel}) async{
    try {

      final hasAttachments = generateTokenModel.attachmentsDocs != null && generateTokenModel.attachmentsDocs!.isNotEmpty;
      late final Response response;

      if(hasAttachments){
        List<MultipartFile> files = [];

        for (final file in generateTokenModel.attachmentsDocs!) {
          files.add(
            await MultipartFile.fromFile(
              file.path,
              filename: file.path.split('/').last,
            ),
          );
        }
        final formData = FormData.fromMap({
          "ticketPayload": jsonEncode(generateTokenModel.toJson()), // JSON STRING
          "attachments": files,                                    // FILES
        });

         response = await apiService.dio.post(ApiEndPoint.generateToken,
                              data: formData,
                              options: Options(contentType: "multipart/form-data"),
                            );
      }else {
        response = await apiService.dio.post(
            ApiEndPoint.generateToken,
            data: generateTokenModel.toJson()
        );
      }

        final result = GenerateTokenResponseModel.fromJson(response.data);

        //  Backend-level failure (password wrong)
        if (!result.success) {
          throw AuthException(message: result.message);
        }

        return result.data;
    } on DioException catch (e) {
      print('STATUS: ${e.response?.statusCode}');
      print('DATA: ${e.response?.data}');
      print('ERROR: ${e.message}');
      if (e.response != null && e.response?.data != null) {
        final statusCode = e.response!.statusCode;
        final msg = e.response?.data['message'];


        throw ServerException(message: msg ?? "fail fetch specific token",statusCode:statusCode );
      }

      throw NoInternetException();
    }
  }

  @override
  Future<DeleteTokenModel> deleteToken({required String tokenId})async {
    try {
      final response = await apiService.dio.delete(
        ApiEndPoint.deleteTokenById(tokenId)
      );

      final result = DeleteTokenResponseModel.fromJson(response.data);

      //  Backend-level failure (password wrong)
      if (!result.success) {
        throw AuthException(message: result.message);
      }

      return result.data;
    } on DioException catch (e) {
      print('STATUS: ${e.response?.statusCode}');
      print('DATA: ${e.response?.data}');
      print('ERROR: ${e.message}');
      if (e.response != null && e.response?.data != null) {
        final statusCode = e.response!.statusCode;
        final msg = e.response?.data['message'];


        throw ServerException(message: msg ?? "fail delete specific token",statusCode:statusCode );
      }

      throw NoInternetException();
    }
  }

  @override
  Future<GenerateTokenModel> updateTokenToken({required UpdateTokenModel updateTokenModel})async {
    try {
      final response = await apiService.dio.patch(
          ApiEndPoint.updateTokenTokenById(updateTokenModel.id),
          data: updateTokenModel.toJson()
      );

      final result = GenerateTokenResponseModel.fromJson(response.data);

      //  Backend-level failure (password wrong)
      if (!result.success) {
        throw AuthException(message: result.message);
      }

      return result.data;
    } on DioException catch (e) {
      print('STATUS: ${e.response?.statusCode}');
      print('DATA: ${e.response?.data}');
      print('ERROR: ${e.message}');
      if (e.response != null && e.response?.data != null) {
        final statusCode = e.response!.statusCode;
        final msg = e.response?.data['message'];


        throw ServerException(message: msg ?? "fail fetch specific update token",statusCode:statusCode );
      }

      throw NoInternetException();
    }
  }

  @override
  Future<TicketDetailsResponse> searchToken({required String tokenNumber})async {
    try {
      final response = await apiService.dio.get(
          ApiEndPoint.getTokenByNumber,
          queryParameters: {"ticketNumber" : tokenNumber }
      );

      final data = TicketDetailsResponse.fromJson(response.data);

      //  Backend-level failure (password wrong)
      if (!data.success) {
        throw AuthException(message: data.message);
      }

      return data;
    } on DioException catch (e) {
      print('STATUS: ${e.response?.statusCode}');
      print('DATA: ${e.response?.data}');
      print('ERROR: ${e.message}');
      if (e.response != null && e.response?.data != null) {
        final statusCode = e.response!.statusCode;
        final msg = e.response?.data['message'];


        throw ServerException(message: msg ?? "fail fetch search token",statusCode:statusCode );
      }

      throw NoInternetException();
    }
  }

}