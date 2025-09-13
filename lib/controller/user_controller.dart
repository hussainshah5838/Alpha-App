import 'package:get/get.dart';

enum UserType { customer, seller }

class UserController extends GetxController {
  final Rx<UserType> _userType = UserType.customer.obs;

  UserType get userType => _userType.value;

  void chooseUserType(UserType type) {
    _userType.value = type;
  }

  bool get isCustomer => _userType.value == UserType.customer;
  bool get isSeller => _userType.value == UserType.seller;
  bool isCustomUser() => _userType.value == UserType.customer;
}
