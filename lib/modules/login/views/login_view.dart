import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:interview_task/utils/common_text_widgets.dart';
import '../logic/login_controller.dart';


class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<LoginController>();
    final commonText = CommonTextWidgets();

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Obx(() {
              final isLoading = controller.isLoading.value;
              final textTheme = Theme.of(context).textTheme;
              final textColor = textTheme.bodyLarge?.color ?? Colors.black;
              final subtitleColor = textTheme.bodyMedium?.color ?? Colors.grey;

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // TITLE
                  commonText.textInter(
                    text: "Welcome 👋",
                    size: 32,
                    color: textTheme.headlineMedium?.color ?? Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                  const SizedBox(height: 8),
                  commonText.textInter(
                    text: "Login to continue",
                    size: 18,
                    color: subtitleColor,
                  ),
                  const SizedBox(height: 40),

                  // MOBILE NUMBER FIELD
                  commonText.textInter(
                    text: "Mobile Number",
                    size: 16,
                    color: textColor,
                    fontWeight: FontWeight.w600,
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    keyboardType: TextInputType.phone,
                    maxLength: 10,
                    onChanged: controller.onPhoneChanged,
                    decoration: InputDecoration(
                      counterText: "",
                      filled: true,
                      fillColor: Theme.of(context).inputDecorationTheme.fillColor,
                      hintText: "Enter 10-digit number",
                      errorText: controller.phoneError.value.isEmpty
                          ? null
                          : controller.phoneError.value,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    style: TextStyle(color: textColor),
                  ),
                  const SizedBox(height: 14),

                  // SEND OTP BUTTON
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      onPressed:
                          controller.isPhoneValid && !isLoading
                              ? controller.sendOtp
                              : null,
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: isLoading && !controller.isOtpSent.value
                          ? const SizedBox(
                              height: 26,
                              width: 26,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Text("Send OTP", style: TextStyle(fontSize: 18)),
                    ),
                  ),
                  const SizedBox(height: 35),

                  // OTP SECTION
                  if (controller.isOtpSent.value) ...[
                    commonText.textInter(
                      text: "OTP",
                      size: 16,
                      color: textColor,
                      fontWeight: FontWeight.w600,
                    ),
                    const SizedBox(height: 8),

                    TextField(
                      enabled: controller.isOtpSent.value,
                      maxLength: 4,
                      keyboardType: TextInputType.number,
                      onChanged: controller.onOtpChanged,
                      decoration: InputDecoration(
                        counterText: "",
                        filled: true,
                        fillColor: Theme.of(context).inputDecorationTheme.fillColor,
                        hintText: "Enter OTP",
                        errorText: controller.otpError.value.isEmpty
                            ? null
                            : controller.otpError.value,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      style: TextStyle(color: textColor),
                    ),
                    const SizedBox(height: 16),

                    // LOGIN BUTTON
                    SizedBox(
                      width: double.infinity,
                      height: 55,
                      child: ElevatedButton(
                        onPressed:
                            controller.isOtpValid && !isLoading
                                ? controller.login
                                : null,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        child: isLoading && controller.isOtpSent.value
                            ? const SizedBox(
                                height: 26,
                                width: 26,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.white,
                                ),
                              )
                            : const Text(
                                "Login",
                                style: TextStyle(
                                    fontSize: 18, color: Colors.white),
                              ),
                      ),
                    ),
                  ],
                ],
              );
            }),
          ),
        ),
      ),
    );
  }
}
