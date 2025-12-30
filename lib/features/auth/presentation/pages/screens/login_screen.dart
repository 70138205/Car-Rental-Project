import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  void _login() {
    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Login Successful!')));
      Navigator.of(context).pushReplacementNamed('/home');
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    const Color colorPrimary = Color(0xFF004E89);
    const Color colorSecondary = Color(0xFF1A659E);

    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: Stack(
        children: [
          Positioned(
            width: size.width,
            height: size.height,
            child: SvgPicture.asset('assets/svg/login.svg', fit: BoxFit.fill),
          ),
          Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(40.0),
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    const SizedBox(height: 50),
                    const Text(
                      'Welcome Back',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.w800,
                        color: colorPrimary,
                      ),
                    ),
                    const SizedBox(height: 60),
                    TextFormField(
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      decoration: InputDecoration(
                        labelText: 'Email',
                        hintText: 'user@example.com',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        prefixIcon: const Icon(
                          Icons.email,
                          color: colorSecondary,
                        ),
                        fillColor: Colors.white,
                        filled: true,
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your email';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 20),
                    TextFormField(
                      controller: _passwordController,
                      obscureText: true,
                      decoration: InputDecoration(
                        labelText: 'Password',
                        hintText: '********',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        prefixIcon: const Icon(
                          Icons.lock,
                          color: colorSecondary,
                        ),
                        fillColor: Colors.white,
                        filled: true,
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your password';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 40),
                    ElevatedButton(
                      onPressed: _login,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: colorSecondary,
                        padding: const EdgeInsets.symmetric(vertical: 18),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                      child: const Text(
                        'LOG IN',
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 30),
                    TextButton(
                      onPressed: () {
                        Navigator.of(context).pushNamed('/signup');
                      },
                      child: const Text.rich(
                        TextSpan(
                          text: "Don't have an account? ",
                          style: TextStyle(color: Colors.black54, fontSize: 15),
                          children: [
                            TextSpan(
                              text: 'Sign Up',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: colorPrimary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 50),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
}
// import 'package:flutter/material.dart';

// import 'package:flutter_svg/flutter_svg.dart';

// class LoginScreen extends StatefulWidget {
//   const LoginScreen({Key? key}) : super(key: key);

//   @override
//   State<LoginScreen> createState() => _LoginScreenState();
// }

// class _LoginScreenState extends State<LoginScreen> {
//   bool isLogin = true;

//   final Color accentColor = const Color(
//     0xFFE44A59,
//   );
//   final Color cardColor = const Color(
//     0

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: Stack(
//         children: [
//           Positioned.fill(
//             child: SvgPicture.asset('assets/svg/logins.svg', fit: BoxFit.cover),
//           ),

//           SingleChildScrollView(
//             child: SizedBox(
//               height: MediaQuery.of(context).size.height,
//               child: Column(
//                 children: [
//                   SizedBox(height: MediaQuery.of(context).padding.top + 80),
//                   Expanded(child: Center(child: _buildFormArea(context))),

//                   Padding(
//                     padding: const EdgeInsets.only(bottom: 50.0),
//                     child: _buildActionButton(),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }


//   Widget _buildFormArea(BuildContext context) {
//     return SizedBox(
//       width: MediaQuery.of(context).size.width * 0.9,
//       height: isLogin ? 500 : 580,
//       child: Stack(
//         children: [
//           Positioned(
//             top: isLogin ? 80 : 50,
//             left: 0,
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 _buildTabButton('Login', true),
//                 _buildTabButton('Sign up', false),
//                 const SizedBox(height: 50),
//                 _buildSocialIcon(Icons.facebook, const Color(0xFF3b5998)),
//                 _buildSocialIcon(Icons.public, const Color(0xFF1da1f2)),
//                 _buildSocialIcon(Icons.email, const Color(0xFFdb4a39)),
//               ],
//             ),
//           ),

//           Positioned(
//             right: 0,
//             bottom: 0,
//             child: Container(
//               width: MediaQuery.of(context).size.width * 0.75,
//               height: isLogin ? 450 : 530,
//               padding: const EdgeInsets.only(
//                 left: 30,
//                 right: 30,
//                 top: 40,
//                 bottom: 40,
//               ),
//               child: isLogin ? _buildLoginForm() : _buildSignupForm(),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildTabButton(String text, bool targetLogin) {
//     bool isSelected = (isLogin == targetLogin);
//     Color tabColor = isSelected ? accentColor : Colors.transparent;

//     return GestureDetector(
//       onTap: () {
//         setState(() {
//           isLogin = targetLogin;
//         });
//       },
//       child: Container(
//         width: 80,
//         height: 40,
//         margin: const EdgeInsets.symmetric(vertical: 4),
//         decoration: BoxDecoration(
//           color: tabColor,
//           borderRadius: const BorderRadius.only(
//             topRight: Radius.circular(20),
//             bottomRight: Radius.circular(20),
//           ),
//         ),
//         alignment: Alignment.center,
//         child: Text(
//           text,
//           style: TextStyle(
//             color: Colors.white,
//             fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildSocialIcon(IconData icon, Color color) {
//     return Container(
//       width: 40,
//       height: 40,
//       margin: const EdgeInsets.symmetric(vertical: 10),
//       decoration: const BoxDecoration(
//         shape: BoxShape.circle,
//         color: Colors.white,
//         boxShadow: [
//           BoxShadow(color: Colors.black38, blurRadius: 5, offset: Offset(0, 3)),
//         ],
//       ),
//       child: Icon(icon, color: color, size: 24),
//     );
//   }

//   Widget _buildInputField(String hintText, IconData icon) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           hintText,
//           style: const TextStyle(color: Colors.white70, fontSize: 16),
//         ),
//         TextField(
//           style: const TextStyle(color: Colors.white),
//           cursorColor: accentColor,
//           decoration: InputDecoration(
//             isDense: true,
//             hintStyle: const TextStyle(color: Colors.white30),
//             suffixIcon: Icon(icon, color: Colors.white54, size: 20),
//             enabledBorder: const UnderlineInputBorder(
//               borderSide: BorderSide(color: Colors.white54),
//             ),
//             focusedBorder: UnderlineInputBorder(
//               borderSide: BorderSide(color: accentColor, width: 2),
//             ),
//           ),
//         ),
//         const SizedBox(height: 20),
//       ],
//     );
//   }

//   Widget _buildLoginForm() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const Text(
//           'Login',
//           style: TextStyle(
//             color: Colors.white,
//             fontSize: 30,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//         const SizedBox(height: 30),
//         _buildInputField('Email', Icons.mail_outline),
//         _buildInputField('Password', Icons.vpn_key_outlined),
//         const Spacer(),
//         const Align(
//           alignment: Alignment.centerRight,
//           child: Text(
//             'Forgot Password?',
//             style: TextStyle(color: Colors.white70, fontSize: 14),
//           ),
//         ),
//         const SizedBox(height: 20),
//       ],
//     );
//   }

//   Widget _buildSignupForm() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const Text(
//           'Sign up',
//           style: TextStyle(
//             color: Colors.white,
//             fontSize: 30,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//         const SizedBox(height: 30),
//         _buildInputField('User name', Icons.person_outline),
//         _buildInputField('Email', Icons.mail_outline),
//         _buildInputField('Password', Icons.vpn_key_outlined),
//         _buildInputField(
//           'Password',
//           Icons.vpn_key_outlined,
//         ), // Confirm Password
//         const Spacer(),
//       ],
//     );
//   }

//   Widget _buildActionButton() {
//     return ElevatedButton(
//       onPressed: () {
//         debugPrint(isLogin ? 'Login button pressed' : 'Sign up button pressed');
//       },
//       style: ElevatedButton.styleFrom(
//         backgroundColor: Colors.white,
//         foregroundColor: cardColor, 
//         minimumSize: const Size(150, 50),
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
//         elevation: 10,
//       ),
//       child: Text(
//         isLogin ? 'Login' : 'Sign up',
//         style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//       ),
//     );
//   }
// }
// import 'package:flutter/material.dart';

// import 'package:flutter_svg/flutter_svg.dart';

// class LoginScreen extends StatefulWidget {
//   const LoginScreen({Key? key}) : super(key: key);

//   @override
//   State<LoginScreen> createState() => _LoginScreenState();
// }

// class _LoginScreenState extends State<LoginScreen> {

//   bool isLogin = true;


//   final Color accentColor = const Color(
//     0xFFE44A59,
//   ); 
//   final Color cardColor = const Color(
//     0xFF1D204F,
//   ); 

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: Stack(
//         children: [
//           Positioned.fill(
//             child: SvgPicture.asset('assets/svg/logo.svg', fit: BoxFit.cover),
//           ),

//           SingleChildScrollView(
//             child: SizedBox(
//               height: MediaQuery.of(context).size.height,
//               child: Column(
//                 children: [
//                   SizedBox(height: MediaQuery.of(context).padding.top + 80),
//                   Expanded(child: Center(child: _buildFormArea(context))),
//                   Padding(
//                     padding: const EdgeInsets.only(bottom: 70.0),
//                     child: _buildActionButton(),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildFormArea(BuildContext context) {
//     return SizedBox(
//       width: MediaQuery.of(context).size.width * 0.9,
//       height: isLogin ? 500 : 580,
//       child: Stack(
//         children: [
//           Positioned(
//             top: isLogin ? 140 : 110,
//             left: 0,
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 _buildTabButton('Login', true),
//                 _buildTabButton('Sign up', false),
//                 const SizedBox(height: 50),
//                 // Social Icons
//                 _buildSocialIcon(Icons.facebook, const Color(0xFF3b5998)),
//                 _buildSocialIcon(Icons.public, const Color(0xFF1da1f2)),
//                 _buildSocialIcon(Icons.email, const Color(0xFFdb4a39)),
//               ],
//             ),
//           ),
//           Positioned(
//             right: 0,
//             bottom: 0,
//             child: Container(
//               width: MediaQuery.of(context).size.width * 0.75,
//               height: isLogin ? 450 : 530,
//               padding: const EdgeInsets.only(
//                 left: 30,
//                 right: 30,
//                 top: 40,
//                 bottom: 40,
//               ),
//               child: isLogin ? _buildLoginForm() : _buildSignupForm(),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildTabButton(String text, bool targetLogin) {
//     bool isSelected = (isLogin == targetLogin);
//     Color tabColor = isSelected ? accentColor : Colors.transparent;

//     return GestureDetector(
//       onTap: () {
//         setState(() {
//           isLogin = targetLogin;
//         });
//       },
//       child: Container(
//         width: 80,
//         height: 40,
//         margin: const EdgeInsets.symmetric(vertical: 4),
//         decoration: BoxDecoration(
//           color: tabColor,
//           borderRadius: const BorderRadius.only(
//             topRight: Radius.circular(20),
//             bottomRight: Radius.circular(20),
//           ),
//         ),
//         alignment: Alignment.center,
//         child: Text(
//           text,
//           style: TextStyle(
//             color: Colors.white,
//             fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildSocialIcon(IconData icon, Color color) {
//     return Container(
//       width: 40,
//       height: 40,
//       margin: const EdgeInsets.symmetric(vertical: 10),
//       decoration: const BoxDecoration(
//         shape: BoxShape.circle,
//         color: Colors.white,
//         boxShadow: [
//           BoxShadow(color: Colors.black38, blurRadius: 5, offset: Offset(0, 3)),
//         ],
//       ),
//       child: Icon(icon, color: color, size: 24),
//     );
//   }

//   Widget _buildInputField(String hintText, IconData icon) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           hintText,
//           style: const TextStyle(color: Colors.white70, fontSize: 16),
//         ),
//         TextField(
//           style: const TextStyle(color: Colors.white),
//           cursorColor: accentColor,
//           decoration: InputDecoration(
//             isDense: true,
//             hintStyle: const TextStyle(color: Colors.white30),
//             suffixIcon: Icon(icon, color: Colors.white54, size: 20),
//             enabledBorder: const UnderlineInputBorder(
//               borderSide: BorderSide(color: Colors.white54),
//             ),
//             focusedBorder: UnderlineInputBorder(
//               borderSide: BorderSide(color: accentColor, width: 2),
//             ),
//           ),
//         ),
//         const SizedBox(height: 20),
//       ],
//     );
//   }

//   Widget _buildLoginForm() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const Text(
//           'Login',
//           style: TextStyle(
//             color: Colors.white,
//             fontSize: 30,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//         const SizedBox(height: 30),
//         _buildInputField('Email', Icons.mail_outline),
//         _buildInputField('Password', Icons.vpn_key_outlined),
//         const Spacer(),
//         const Align(
//           alignment: Alignment.centerRight,
//           child: Text(
//             'Forgot Password?',
//             style: TextStyle(color: Colors.white70, fontSize: 14),
//           ),
//         ),
//         const SizedBox(height: 20),
//       ],
//     );
//   }

//   Widget _buildSignupForm() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const SizedBox(height: 40),
//         const Text(
//           'Sign up',
//           style: TextStyle(
//             color: Colors.white,
//             fontSize: 30,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//         const SizedBox(height: 45),
//         _buildInputField('User name', Icons.person_outline),
//         _buildInputField('Email', Icons.mail_outline),
//         _buildInputField('Password', Icons.vpn_key_outlined),
//         // _buildInputField(
//         //   'Password',
//         //   Icons.vpn_key_outlined,
//         // ), // Confirm Password
//         const Spacer(),
//       ],
//     );
//   }

//   Widget _buildActionButton() {
//     return ElevatedButton(
//       onPressed: () {
//         debugPrint(isLogin ? 'Login button pressed' : 'Sign up button pressed');
//       },
//       style: ElevatedButton.styleFrom(
//         backgroundColor: Colors.white,
//         foregroundColor: cardColor,
//         minimumSize: const Size(150, 50),
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
//         elevation: 10,
//       ),
//       child: Text(
//         isLogin ? 'Login' : 'Sign up',
//         style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//       ),
//     );
//   }
// }
