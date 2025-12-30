// import 'package:flutter/material.dart';

// // Profile options ke liye alag widget
// class ProfileOptionTile extends StatelessWidget {
//   final IconData icon;
//   final String title;
//   final VoidCallback onTap;
//   final bool isLogout;

//   const ProfileOptionTile({
//     Key? key,
//     required this.icon,
//     required this.title,
//     required this.onTap,
//     this.isLogout = false,
//   }) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       margin: const EdgeInsets.symmetric(vertical: 8.0),
//       elevation: 2,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//       child: ListTile(
//         leading: Icon(
//           icon,
//           color: isLogout ? Colors.red : Colors.blue.shade700,
//           size: 28,
//         ),
//         title: Text(
//           title,
//           style: TextStyle(
//             fontSize: 16,
//             color: isLogout ? Colors.red : Colors.black87,
//             fontWeight: isLogout ? FontWeight.bold : FontWeight.normal,
//           ),
//         ),
//         trailing: const Icon(
//           Icons.arrow_forward_ios,
//           size: 18,
//           color: Colors.grey,
//         ),
//         onTap: onTap,
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import '/features/auth/presentation/theme/color.dart'; 


class ProfileOptionTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;
  final bool isLogout;

  const ProfileOptionTile({
    Key? key,
    required this.icon,
    required this.title,
    required this.onTap,
    this.isLogout = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      elevation: 2,
      color: cream, 
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: Icon(
          icon,
          color: isLogout ? errorRed : burgundy, 
          size: 28,
        ),
        title: Text(
          title,
          style: TextStyle(
            fontSize: 16,
            color: isLogout ? errorRed : black, 
            fontWeight: isLogout ? FontWeight.bold : FontWeight.normal,
          ),
        ),
        trailing: Icon(
          Icons.arrow_forward_ios,
          size: 18,
          color: grey, 
        ),
        onTap: onTap,
      ),
    );
  }
}
