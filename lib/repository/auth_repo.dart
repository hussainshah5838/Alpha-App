import 'dart:convert';
import 'package:alpha_complete/config/api/api_client_interface.dart';
import 'package:alpha_complete/constants/app_constant.dart';
import 'package:alpha_complete/controller/user_controller.dart';
import 'package:alpha_complete/model/account_action_response.dart';
import 'package:alpha_complete/model/auth_response.dart';
import 'package:alpha_complete/view/widget/snakbar.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthRepository {
  final ApiClientInterface apiClient;
  final SharedPreferences prefs;
  AuthRepository({required this.apiClient,required this.prefs});

  Future<AccountActionResponse?> register({required String username,required String email, required String password}) async {
    final response = await apiClient.post(AppConstants.registerUser, {'name': username,'email': email, 'password': password});
    if (response != null) {
      try {
        return AccountActionResponse.fromJson(jsonDecode(response.body));
      } catch (e) {
        return null;
      }
    }
    return null;
  }

    Future<AuthResponse?> loginUser({
    required String email,
    required String password,
  }) async {
    final response = await apiClient.post(AppConstants.loginUser, {
      'email': email,
      'password': password,
    });
    
    if (response != null) {
      try {
        final user = AuthResponse.fromJson(jsonDecode(response.body));
        await prefs.setString(AppConstants.token, user.token);
        return user;
      } catch (e) {
        return null;
      }
    }
    return null;
  }

  Future<AuthResponse?> verifyOtp({
    required String email,
    required int otp,
    required String password,
    required String name,
    UserType role =UserType.customer
  }) async {
   
    final response = await apiClient.post(AppConstants.verifyOtp, {
      'email': email,
      'otp': otp,
      'password': password,
      'name': name,
      'role': role==UserType.customer?"user":"",
    });
    
    if (response != null) {
      try {
        final user = AuthResponse.fromJson(jsonDecode(response.body));
        await prefs.setString(AppConstants.token, user.token);
        return user;
      } catch (e) {
        return null;
      }
    }
    return null;
  }
  

Future<AccountActionResponse?> forgetPassword({required String email}) async {
    final response = await apiClient.post(AppConstants.forgotPassword, {'email': email});
    
    if (response != null) {
      try {
        return AccountActionResponse.fromJson(jsonDecode(response.body));
      } catch (e) {
        return null;
      }
    }
    return null;
  }
  
   Future<bool?> resetPassword({
    required String email,
    required int otp,
    required String newPassword,
  }) async {
    final response = await apiClient.post(AppConstants.resetPassword, {
      'email': email,
      'otp': otp,
      'newPassword': newPassword,
    });
    if (response != null) {
      try {
        final result = jsonDecode(response.body);
        showToast(result['message']);
        return true;
      } catch (e) {
        return false;
      }
    }
    return null;
  }
  
  
  Future<bool?> becomeSeller({
    required String password,
  }) async {
    final response = await apiClient.post(AppConstants.becomeSeller, {
      'password': password,
    });
    if (response != null) {
      try {
        final result = jsonDecode(response.body);
        showToast(result['message']);
        return true;
      } catch (e) {
        return false;
      }
    }
    return null;
  }
  

}