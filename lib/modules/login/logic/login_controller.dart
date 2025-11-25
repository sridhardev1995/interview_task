import 'package:get/get.dart';
import 'package:hive/hive.dart';
import '../data/login_repository.dart';

class LoginController extends GetxController {
  final LoginRepository repo;

  LoginController(this.repo);

  var phone = "".obs;
  var otp = "".obs;

  var phoneError = "".obs;
  var otpError = "".obs;

  var isOtpSent = false.obs;
  var isLoading = false.obs;

  bool get isPhoneValid => phone.value.length == 10;
  bool get isOtpValid => otp.value.length == 4;

  // ---------------- PHONE CHANGE ----------------
  void onPhoneChanged(String v) {
    phone.value = v;
    phoneError.value = v.length == 10 ? "" : "Enter valid phone number";
  }

  // ---------------- OTP CHANGE ----------------
  void onOtpChanged(String v) {
    otp.value = v;
    otpError.value = v.length == 4 ? "" : "Enter 4-digit OTP";
  }

  // ---------------- SEND OTP ----------------
  Future<void> sendOtp() async {
    isLoading.value = true;
    await Future.delayed(const Duration(seconds: 2)); // simulate API
    isOtpSent.value = true;
    isLoading.value = false;
    Get.defaultDialog(
      title: "OTP Sent",
      middleText: "Your OTP is 1234",
      textConfirm: "OK",
      onConfirm: () => Get.back(),
    );
  }

  // ---------------- LOGIN ----------------
  Future<void> login() async {
    if (otp.value != "1234") {
      otpError.value = "Incorrect OTP";
      return;
    }

    isLoading.value = true;
    await Future.delayed(const Duration(seconds: 2)); // simulate API
    isLoading.value = false;

    Hive.box('authBox').put('isLogged', true);

    Get.offAllNamed('/dashboard');
  }
}
