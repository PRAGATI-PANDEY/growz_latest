import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/auth_providers.dart';
import 'dashboard_page.dart';

class OtpPage extends ConsumerStatefulWidget {
  const OtpPage({super.key});

  @override
  ConsumerState<OtpPage> createState() => _OtpPageState();
}

class _OtpPageState extends ConsumerState<OtpPage> {

  final List<TextEditingController> _otpControllers = List.generate(6, (index) => TextEditingController());

  // void _handleVerify() async {
  //   String otp = _otpControllers.map((e) => e.text).join();
  //
  //   if (otp.length < 6) {
  //     ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Please enter 6-digit OTP")));
  //     return;
  //   }
  //
  //   final success = await ref.read(authProvider.notifier).verifyOtp(otp);
  //
  //   if (success) {
  //     if (!mounted) return;
  //
  //     Navigator.pushReplacement(
  //       context,
  //       MaterialPageRoute(builder: (context) => const DashboardContent()),
  //     );
  //   } else {
  //     final error = ref.read(authProvider).error;
  //     if (error != null && mounted) {
  //       ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(error)));
  //     }
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset('assets/images/icon-app.png', height: 120, width: 120, fit: BoxFit.contain),
              const SizedBox(height: 30),
              const Text('Enter OTP', style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Colors.black)),
              const SizedBox(height: 10),
              const Text(
                'We have sent a 6-digit OTP to your email.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 15, color: Colors.grey),
              ),
              const SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: List.generate(
                  6,
                      (index) => SizedBox(
                    width: 45,
                    child: TextField(
                      controller: _otpControllers[index],
                      keyboardType: TextInputType.number,
                      maxLength: 1,
                      textAlign: TextAlign.center,
                      decoration: InputDecoration(
                        counterText: "",
                        filled: true,
                        fillColor: Colors.grey[100],
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide.none),
                      ),
                      onChanged: (value) {
                        if (value.isNotEmpty && index < 5) {
                          FocusScope.of(context).nextFocus();
                        } else if (value.isEmpty && index > 0) {
                          FocusScope.of(context).previousFocus();
                        }
                      },
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                height: 50,
                // child: ElevatedButton(
                //   onPressed: ,
                //   style: ElevatedButton.styleFrom(
                //     backgroundColor: const Color(0xFF03002E),
                //     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                //   ),
                //   child: authState.isLoading
                //       ? const CircularProgressIndicator(color: Colors.white)
                //       : const Text('Verify', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600)),
                // ),
              ),
              const SizedBox(height: 20),
              GestureDetector(
                onTap: () {

                },
                child: const Text(
                  'Didn’t receive code? Resend',
                  style: TextStyle(color: Color(0xFF03002E), fontSize: 14, fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}