import 'package:jarkly/features/token/model/peeople_seach_model.dart';
import 'model/token_model.dart';

abstract class TokenRepository {
  Future<TokenListResponseModel> loadTokenList({int page = 1, int limit = 8,Map<String, dynamic>? filters});
  Future<TicketDetailsResponse> loadIndexToken({required String tokenId});
  Future filterApply();
  Future sortApply();
  Future<List<ClientModel>> loadClientList({required String companyId});
  Future<List<EmployeeModel>> loadEmployeeList();
  Future<GenerateTokenModel> generateToken({required GenerateTokenModel generateTokenModel});
  Future<GenerateTokenModel> updateTokenToken({required UpdateTokenModel updateTokenModel});
  Future<DeleteTokenModel> deleteToken({required String tokenId});
  Future<TicketDetailsResponse> searchToken({required String tokenNumber});
}
