import 'dart:convert';
import 'dart:io';

import 'package:handy_man/core/model/common/delete_account/delete_Account_request.dart';
import 'package:handy_man/core/model/common/error/common_response.dart';
import 'package:handy_man/core/model/common/error/error_response.dart';
import 'package:handy_man/core/model/common/register/customer_register_request.dart';
import 'package:handy_man/core/model/common/user/update_user_request.dart';
import 'package:handy_man/core/model/common/user/update_user_response.dart';
import 'package:handy_man/core/remote/network/api_url.dart';
import 'package:handy_man/core/remote/network/base_repository.dart';
import 'package:handy_man/utils/enums.dart';
import 'package:handy_man/utils/storage/secure_storage.dart';

class CustomerAuthRepository extends BaseRepository {
  CustomerAuthRepository._internal();
  static final instance = CustomerAuthRepository._internal();

  /// POST: /Customer/CreateCustomer
  /// Purpose: Registers a new customer with the provided details
  Future<Object?> apiCustomerRegister(CustomerRegisterRequest requestParams) async {
    final token = await SecureStorageService.getToken();

    final response = await networkRepository.call(
      method: Method.post,
      pathUrl: ApiUrls.pathCustomerRegister,
      body: jsonEncode(requestParams.toJson()),
      headers: buildHeaders(token: token),
    );

    if (response?.statusCode == HttpStatus.ok) {
      final registerResponse = commonResponseFromJson(jsonEncode(response?.data));
      return registerResponse;
    } else {
      return CommonResponse.fromJson(response?.data ?? {});
    }
  }

  /// PUT: /Customer/updatecustomer/{userId}
  /// Purpose: Updates an existing customer’s profile using the provided userId and updated data
  Future<Object?> apiUpdateCustomerProfile(String userId, UpdateUserRequest requestParams) async {
    final token = await SecureStorageService.getToken();

    final response = await networkRepository.call(
      method: Method.post,
      pathUrl: ApiUrls.pathUpdateUser,
      body: jsonEncode(requestParams.toJson()),
      headers: buildHeaders(token: token),
    );

    if (response?.statusCode == HttpStatus.ok) {
      final updateUserResponse = updateUserResponseFromJson(jsonEncode(response?.data));
      return updateUserResponse;
    } else {
      throw ErrorResponse.fromJson(response?.data ?? {});
    }
  }

  Future<Object?> apiDeleteCustomer(DeleteAccountRequest requestParams) async {
    final token = await SecureStorageService.getToken();

    final response = await networkRepository.call(
      method: Method.post,
      pathUrl: ApiUrls.pathCustomerDelete,
      body: jsonEncode(requestParams.toJson()),
      headers: buildHeaders(token: token),
    );

    if (response?.statusCode == HttpStatus.ok) {
      final commonResponse = commonResponseFromJson(jsonEncode(response?.data));
      return commonResponse;
    } else {
      throw ErrorResponse.fromJson(response?.data ?? {});
    }
  }
}
