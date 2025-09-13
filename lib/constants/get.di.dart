import 'package:alpha_complete/config/api/api_client.dart';
import 'package:alpha_complete/config/api/api_client_interface.dart';
import 'package:alpha_complete/constants/app_constant.dart';
import 'package:alpha_complete/controller/auth_controller.dart';
import 'package:alpha_complete/controller/user_controller.dart';
import 'package:alpha_complete/repository/auth_repo.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future <void> init() async{
   final sharedPreferences = await SharedPreferences.getInstance();
  Get.lazyPut(() => sharedPreferences);
  ApiClientInterface apiClient = ApiClient(prefs: Get.find(), baseUrl: AppConstants.baseUrl);
  Get.lazyPut(() => apiClient);
  // Repository
  Get.lazyPut(() => AuthRepository(apiClient: Get.find(),prefs: Get.find()));


  // Controller
  Get.lazyPut<AuthController>(() => AuthController(authRepository: Get.find()));
  //  Get.put(AuthController(authRepository: Get.find()), permanent: true);
    Get.put(UserController());

  
}