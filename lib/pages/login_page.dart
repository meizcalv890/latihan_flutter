import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:latihan_flutter/components/mybutton.dart';
import 'package:latihan_flutter/components/myimage.dart';
import 'package:latihan_flutter/components/mytextfield.dart';
import 'package:latihan_flutter/routes/routes.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final txtUsername = TextEditingController();
  final txtPassword = TextEditingController();
  String statusLogin = '';

  @override
  void dispose() {
    txtUsername.dispose();
    txtPassword.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login Page')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const MyImage(
              imagePath: 'assets/images/OIP.webp',
              width: 120,
              height: 120,
              borderRadius: 15,
            ),
            const SizedBox(height: 15),
            const Text('Silakan isi username dan password'),
            MyTextField(
              label: 'Username',
              hint: 'Masukkan Username',
              textEditingController: txtUsername,
              icon: Icons.email_outlined,
            ),
            MyTextField(
              label: 'Password',
              hint: 'Masukkan Password',
              textEditingController: txtPassword,
              isPassword: true,
              icon: Icons.lock_outline,
            ),
            const SizedBox(height: 10),
            MyButton(
              text: 'Login',
              onPressed: () {
                if (txtUsername.text == 'admin' && txtPassword.text == 'admin') {
                  Get.offAllNamed(Routes.home);
                } else {
                  setState(() => statusLogin = 'Login Gagal');
                }
              },
            ),
            const SizedBox(height: 10),
            Text(statusLogin),
          ],
        ),
      ),
    );
  }
}
