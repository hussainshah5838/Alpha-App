import 'package:alpha_complete/controller/user_controller.dart';
import 'package:alpha_complete/repository/auth_repo.dart';
import 'package:alpha_complete/model/account_action_response.dart';
import 'package:alpha_complete/view/widget/snakbar.dart';
import 'package:get/get.dart';


class AuthController extends GetxController implements GetxService {
  final AuthRepository authRepository;
  AuthController({ required this.authRepository});
  static AuthController get find => Get.find<AuthController>();
  
  AccountActionResponse? _accountActionResponse;
  AccountActionResponse? get accountActionResponse => _accountActionResponse;
  


  Future<bool?> register({required String username,required String email, required String password}) async {
    showLoading();
     final result = await authRepository.register(username: username, email: email, password: password);
      if (result != null) {
        showToast(result.message);
        _accountActionResponse = result;
        update();
        return true;
      } else {
        return false;
      }
  }

Future<bool?> loginUser({
    required String email,
    required String password,
  }) async {
    showLoading();
     final result = await authRepository.loginUser(
        email: email,
        password: password,
      );
        if (result != null) {
        showToast(result.message);
        return true;
        } else {
        return false;
      }
  }
  
  Future<bool?> verifyOtp({
    required String email,
    required int otp,
    required String password,
    required String name,
    UserType role = UserType.customer
  }) async {
    showLoading();
     final result = await authRepository.verifyOtp(
        email: email,
        otp: otp,
        password: password,
        name: name,
        role: role,
      );
      if (result != null) {
        showToast(result.message);
        
        return true;
      } else {
        return false;
      }
  }

     Future<bool?> resetPassword({
      required String email,
      required int otp,
      required String newPassword,
    }) async {
      showLoading();
      final result = await authRepository.resetPassword(
          email: email,
          otp: otp,
          newPassword: newPassword,
        );
          if (result != null && result) {
          return true;
          } else {
          return false;
        }
    }

 Future<bool?> forgetPassword({required String email}) async {
    showLoading();
     final result = await authRepository.forgetPassword(email: email);
      if (result != null) {
        showToast(result.message);
        _accountActionResponse = result;
        update();
        return true;
      } else {
        return false;
      }
  }
    
     Future<bool?> becomeSeller({
      required String email,
      required int otp,
      required String newPassword,
    }) async {
      showLoading();
      final result = await authRepository.becomeSeller(
          password: newPassword,
        );
          if (result != null && result) {
          return true;
          } else {
          return false;
        }
    }
  
}