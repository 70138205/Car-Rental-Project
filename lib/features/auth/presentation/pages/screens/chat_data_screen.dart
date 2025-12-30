
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'chat_screen.dart';
// const Color primaryBlue = Color(0xFF1E88E5);
// const Color backgroundGray = Color(0xFFF0F0F0);
// const Color incomingChatColor = Color(0xFFE0E0E0);
// const Color outgoingChatColor = Color(0xFF1E88E5); 
// class ChatMessage {
//   final String text;
//   final String time;
//   final bool isMe;
//   final String? type;

//   ChatMessage({
//     required this.text,
//     required this.time,
//     required this.isMe,
//     this.type = 'text',
//   });
// }

// final List<ChatMessage> mockMessages = [
//   ChatMessage(
//     text:
//         'Lorem Ipsum is simply dummy text of the printing and typesetting industry.',
//     time: '08:04 pm',
//     isMe: false,
//   ),
//   ChatMessage(
//     text:
//         'Lorem Ipsum is simply dummy text of the printing and typesetting industry.',
//     time: '08:04 pm',
//     isMe: true,
//   ),
//   ChatMessage(text: '', time: '08:04 pm', isMe: false, type: 'image'),
//   ChatMessage(text: '', time: '08:04 pm', isMe: true, type: 'audio'),
// ];
// class CustomStatusBar extends StatelessWidget {
//   final String title;
//   final VoidCallback? onBack;

//   const CustomStatusBar({required this.title, this.onBack, Key? key})
//     : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     final double osStatusHeight = MediaQuery.of(context).padding.top;

//     SystemChrome.setSystemUIOverlayStyle(
//       const SystemUiOverlayStyle(
//         statusBarIconBrightness: Brightness.light,
//         statusBarBrightness: Brightness.dark,
//         statusBarColor: Colors.transparent,
//       ),
//     );

//     return Container(
//       color: primaryBlue,
//       padding: EdgeInsets.only(
//         top: osStatusHeight + 5,
//         left: 20,
//         right: 20,
//         bottom: 15,
//       ),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               const Expanded(
//                 child: Align(
//                   alignment: Alignment.centerLeft,
//                   child: Text(
//                     '9:41',
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontWeight: FontWeight.bold,
//                       fontSize: 15,
//                       height: 1.0,
//                     ),
//                   ),
//                 ),
//               ),
//               Container(
//                 width: 100,
//                 height: 25,
//                 decoration: BoxDecoration(
//                   color: Colors.black,
//                   borderRadius: BorderRadius.circular(20),
//                 ),
//               ),
//               const Expanded(
//                 child: Align(
//                   alignment: Alignment.centerRight,
//                   child: Row(
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       Icon(
//                         Icons.signal_cellular_4_bar,
//                         color: Colors.white,
//                         size: 18,
//                       ),
//                       SizedBox(width: 4),
//                       Icon(Icons.wifi, color: Colors.white, size: 18),
//                       SizedBox(width: 4),
//                       Icon(Icons.battery_full, color: Colors.white, size: 18),
//                     ],
//                   ),
//                 ),
//               ),
//             ],
//           ),

//           const SizedBox(height: 15),
//           Row(
//             children: [
//               IconButton(
//                 icon: const Icon(
//                   Icons.arrow_back,
//                   color: Colors.white,
//                   size: 26,
//                 ),
//                 onPressed: onBack,
//               ),
//               const SizedBox(width: 8),
//               Text(
//                 title,
//                 style: const TextStyle(
//                   color: Colors.white,
//                   fontWeight: FontWeight.bold,
//                   fontSize: 20,
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }
// class MessageBubble extends StatelessWidget {
//   final ChatMessage message;

//   const MessageBubble({required this.message, super.key});

//   Widget _buildContent(BuildContext context) {
//     switch (message.type) {
//       case 'image':
//         return Container(
//           width: 180,
//           height: 180,
//           decoration: BoxDecoration(
//             color: Colors.grey.shade300,
//             borderRadius: BorderRadius.circular(12),
//           ),
//           child: ClipRRect(
//             borderRadius: BorderRadius.circular(12),
//             child: Image.asset(
//               'assets/images/john.jpg', 
//               fit: BoxFit.cover,
//               errorBuilder: (context, error, stackTrace) {
//                 return const Center(
//                   child: Text(
//                     'Image not found',
//                     style: TextStyle(color: Colors.black54),
//                   ),
//                 );
//               },
//             ),
//           ),
//         );
//       case 'audio':
//         return Container(
//           padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
//           decoration: BoxDecoration(
//             color: Colors.white,
//             borderRadius: BorderRadius.circular(20),
//           ),
//           child: Row(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               const Icon(Icons.play_arrow, color: primaryBlue, size: 24),
//               const SizedBox(width: 8),
//               SizedBox(
//                 width: 100,
//                 height: 20,
//                 child: CustomPaint(painter: WavePainter(primaryBlue)),
//               ),
//               const SizedBox(width: 8),
//               const Text(
//                 '• 0:13',
//                 style: TextStyle(color: Colors.black, fontSize: 13),
//               ),
//             ],
//           ),
//         );
//       default:
//         return Text(
//           message.text,
//           style: TextStyle(
//             color: message.isMe ? Colors.white : Colors.black87,
//             fontSize: 15,
//           ),
//         );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final bool isMe = message.isMe;

//     return Padding(
//       padding: const EdgeInsets.only(bottom: 20),
//       child: Column(
//         crossAxisAlignment: isMe
//             ? CrossAxisAlignment.end
//             : CrossAxisAlignment.start,
//         children: [
//           Row(
//             mainAxisAlignment: isMe
//                 ? MainAxisAlignment.end
//                 : MainAxisAlignment.start,
//             crossAxisAlignment: CrossAxisAlignment.end,
//             children: [
//               if (!isMe) ...[
//                 Container(
//                   width: 30,
//                   height: 30,
//                   decoration: BoxDecoration(
//                     color: Colors.grey.shade300,
//                     shape: BoxShape.circle,
//                   ),
//                 ),
//                 const SizedBox(width: 8),
//               ],
//               Container(
//                 constraints: BoxConstraints(
//                   maxWidth: MediaQuery.of(context).size.width * 0.7,
//                 ),
//                 padding: message.type == 'audio'
//                     ? const EdgeInsets.all(0)
//                     : const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//                 decoration: BoxDecoration(
//                   color: isMe ? outgoingChatColor : incomingChatColor,
//                   borderRadius: BorderRadius.only(
//                     topLeft: const Radius.circular(16),
//                     topRight: const Radius.circular(16),
//                     bottomLeft: isMe
//                         ? const Radius.circular(16)
//                         : const Radius.circular(4),
//                     bottomRight: isMe
//                         ? const Radius.circular(4)
//                         : const Radius.circular(16),
//                   ),
//                 ),
//                 child: _buildContent(context),
//               ),
//               if (isMe) ...[
//                 const SizedBox(width: 8),
//                 Container(
//                   width: 30,
//                   height: 30,
//                   decoration: BoxDecoration(
//                     color: primaryBlue.withOpacity(0.5),
//                     shape: BoxShape.circle,
//                   ),
//                 ),
//               ],
//             ],
//           ),
//           const SizedBox(height: 4),
//           Row(
//             mainAxisAlignment: isMe
//                 ? MainAxisAlignment.end
//                 : MainAxisAlignment.start,
//             children: [
//               if (!isMe) const SizedBox(width: 38),
//               Text(
//                 message.time,
//                 style: TextStyle(color: Colors.grey.shade600, fontSize: 11),
//               ),
//               const SizedBox(width: 4),
//               Text(
//                 isMe ? 'Esther Howard' : 'Sheila Lemke',
//                 style: TextStyle(color: Colors.grey.shade600, fontSize: 11),
//               ),
//               if (isMe) const SizedBox(width: 38),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }
// class WavePainter extends CustomPainter {
//   final Color color;
//   WavePainter(this.color);

//   @override
//   void paint(Canvas canvas, Size size) {
//     final paint = Paint()
//       ..color = color
//       ..strokeWidth = 1.5
//       ..strokeCap = StrokeCap.round;

//     const int barCount = 15;
//     final List<double> heights = [
//       0.2,
//       0.4,
//       0.7,
//       0.9,
//       0.5,
//       0.8,
//       0.3,
//       0.6,
//       0.9,
//       0.7,
//       0.4,
//       0.6,
//       0.5,
//       0.3,
//       0.2,
//     ];

//     for (int i = 0; i < barCount; i++) {
//       final double x = (size.width / barCount) * i + 3;
//       final double barHeight = size.height * heights[i];
//       final double yStart = (size.height - barHeight) / 2;
//       final double yEnd = yStart + barHeight;
//       canvas.drawLine(Offset(x, yStart), Offset(x, yEnd), paint);
//     }
//   }

//   @override
//   bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
// }
// class ChatDataScreen extends StatelessWidget {
//   final ChatUser user;

//   const ChatDataScreen({required this.user, super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: backgroundGray,
//       body: Column(
//         children: [
//           // ✅ Blue CustomStatusBar with black notch
//           CustomStatusBar(
//             title: user.name,
//             onBack: () => Navigator.pop(context),
//           ),

//           // Online status and profile image
//           Container(
//             color: primaryBlue,
//             padding: const EdgeInsets.only(bottom: 10),
//             child: Center(
//               child: Column(
//                 children: [
//                   Container(
//                     width: 70,
//                     height: 70,
//                     decoration: BoxDecoration(
//                       color: Colors.grey.shade500,
//                       shape: BoxShape.circle,
//                       border: Border.all(color: Colors.white, width: 2),
//                     ),
//                   ),
//                   const SizedBox(height: 4),
//                   const Text(
//                     'Online',
//                     style: TextStyle(color: Colors.white70, fontSize: 13),
//                   ),
//                 ],
//               ),
//             ),
//           ),

//           // Message List Area
//           Expanded(
//             child: Container(
//               color: Colors.white,
//               child: ListView(
//                 reverse: true,
//                 padding: const EdgeInsets.all(20),
//                 children: [
//                   MessageBubble(message: mockMessages[3]),
//                   MessageBubble(message: mockMessages[2]),
//                   MessageBubble(message: mockMessages[1]),
//                   MessageBubble(message: mockMessages[0]),
//                   const Padding(
//                     padding: EdgeInsets.symmetric(vertical: 20),
//                     child: Center(
//                       child: Text(
//                         'TODAY',
//                         style: TextStyle(
//                           color: Colors.black54,
//                           fontWeight: FontWeight.bold,
//                           fontSize: 12,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ].reversed.toList(),
//               ),
//             ),
//           ),

//           // Input Bar
//           Container(
//             padding: const EdgeInsets.all(10),
//             decoration: BoxDecoration(
//               color: Colors.white,
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.black.withOpacity(0.1),
//                   blurRadius: 10,
//                   offset: const Offset(0, -2),
//                 ),
//               ],
//             ),
//             child: Row(
//               children: [
//                 const Icon(
//                   Icons.add_circle_outline,
//                   color: Colors.grey,
//                   size: 28,
//                 ),
//                 const SizedBox(width: 8),
//                 Expanded(
//                   child: Container(
//                     padding: const EdgeInsets.symmetric(horizontal: 15),
//                     decoration: BoxDecoration(
//                       color: backgroundGray,
//                       borderRadius: BorderRadius.circular(25),
//                     ),
//                     child: const TextField(
//                       decoration: InputDecoration(
//                         hintText: 'Type a message here...',
//                         border: InputBorder.none,
//                       ),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(width: 8),
//                 const Icon(Icons.mic, color: primaryBlue, size: 28),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '/features/auth/presentation/theme/color.dart'; // ✅ Use your global color file

import 'chat_screen.dart';

class ChatMessage {
  final String text;
  final String time;
  final bool isMe;
  final String? type;

  ChatMessage({
    required this.text,
    required this.time,
    required this.isMe,
    this.type = 'text',
  });
}

final List<ChatMessage> mockMessages = [
  ChatMessage(
    text:
        'Lorem Ipsum is simply dummy text of the printing and typesetting industry.',
    time: '08:04 pm',
    isMe: false,
  ),
  ChatMessage(
    text:
        'Lorem Ipsum is simply dummy text of the printing and typesetting industry.',
    time: '08:04 pm',
    isMe: true,
  ),
  ChatMessage(text: '', time: '08:04 pm', isMe: false, type: 'image'),
  ChatMessage(text: '', time: '08:04 pm', isMe: true, type: 'audio'),
];

class CustomStatusBar extends StatelessWidget {
  final String title;
  final VoidCallback? onBack;

  const CustomStatusBar({required this.title, this.onBack, Key? key})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    final double osStatusHeight = MediaQuery.of(context).padding.top;

    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
        statusBarColor: Colors.transparent,
      ),
    );

    return Container(
      color: burgundy, // ✅ replaced primaryBlue
      padding: EdgeInsets.only(
        top: osStatusHeight + 5,
        left: 20,
        right: 20,
        bottom: 15,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                '9:41',
                style: TextStyle(
                  color: white,
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                  height: 1.0,
                ),
              ),
              Container(
                width: 100,
                height: 25,
                decoration: BoxDecoration(
                  color: black,
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.signal_cellular_4_bar, color: white, size: 18),
                  SizedBox(width: 4),
                  Icon(Icons.wifi, color: white, size: 18),
                  SizedBox(width: 4),
                  Icon(Icons.battery_full, color: white, size: 18),
                ],
              ),
            ],
          ),
          const SizedBox(height: 15),
          Row(
            children: [
              IconButton(
                icon: const Icon(Icons.arrow_back, color: white, size: 26),
                onPressed: onBack,
              ),
              const SizedBox(width: 8),
              Text(
                title,
                style: const TextStyle(
                  color: white,
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class MessageBubble extends StatelessWidget {
  final ChatMessage message;

  const MessageBubble({required this.message, super.key});

  Widget _buildContent(BuildContext context) {
    switch (message.type) {
      case 'image':
        return Container(
          width: 180,
          height: 180,
          decoration: BoxDecoration(
            color: grey.withOpacity(0.2),
            borderRadius: BorderRadius.circular(12),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              'assets/images/john.jpg',
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => const Center(
                child: Text('Image not found', style: TextStyle(color: black)),
              ),
            ),
          ),
        );

      case 'audio':
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          decoration: BoxDecoration(
            color: white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.play_arrow, color: burgundy, size: 24),
              const SizedBox(width: 8),
              SizedBox(
                width: 100,
                height: 20,
                child: CustomPaint(painter: WavePainter(burgundy)),
              ),
              const SizedBox(width: 8),
              const Text(
                '• 0:13',
                style: TextStyle(color: black, fontSize: 13),
              ),
            ],
          ),
        );

      default:
        return Text(
          message.text,
          style: TextStyle(color: message.isMe ? white : black, fontSize: 15),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isMe = message.isMe;

    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: isMe
            ? CrossAxisAlignment.end
            : CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: isMe
                ? MainAxisAlignment.end
                : MainAxisAlignment.start,
            children: [
              if (!isMe)
                Container(
                  width: 30,
                  height: 30,
                  decoration: BoxDecoration(
                    color: grey.withOpacity(0.3),
                    shape: BoxShape.circle,
                  ),
                ),
              if (!isMe) const SizedBox(width: 8),
              Container(
                constraints: BoxConstraints(
                  maxWidth: MediaQuery.of(context).size.width * 0.7,
                ),
                padding: message.type == 'audio'
                    ? const EdgeInsets.all(0)
                    : const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: isMe ? burgundy : cream, // ✅ themed
                  borderRadius: BorderRadius.only(
                    topLeft: const Radius.circular(16),
                    topRight: const Radius.circular(16),
                    bottomLeft: isMe
                        ? const Radius.circular(16)
                        : const Radius.circular(4),
                    bottomRight: isMe
                        ? const Radius.circular(4)
                        : const Radius.circular(16),
                  ),
                ),
                child: _buildContent(context),
              ),
              if (isMe) const SizedBox(width: 8),
              if (isMe)
                Container(
                  width: 30,
                  height: 30,
                  decoration: BoxDecoration(
                    color: burgundy.withOpacity(0.5),
                    shape: BoxShape.circle,
                  ),
                ),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: isMe
                ? MainAxisAlignment.end
                : MainAxisAlignment.start,
            children: [
              if (!isMe) const SizedBox(width: 38),
              Text(message.time, style: TextStyle(color: grey, fontSize: 11)),
              const SizedBox(width: 4),
              Text(
                isMe ? 'Esther Howard' : 'Sheila Lemke',
                style: TextStyle(color: grey, fontSize: 11),
              ),
              if (isMe) const SizedBox(width: 38),
            ],
          ),
        ],
      ),
    );
  }
}

class WavePainter extends CustomPainter {
  final Color color;
  WavePainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1.5
      ..strokeCap = StrokeCap.round;

    const int barCount = 15;
    final List<double> heights = [
      0.2,
      0.4,
      0.7,
      0.9,
      0.5,
      0.8,
      0.3,
      0.6,
      0.9,
      0.7,
      0.4,
      0.6,
      0.5,
      0.3,
      0.2,
    ];

    for (int i = 0; i < barCount; i++) {
      final double x = (size.width / barCount) * i + 3;
      final double barHeight = size.height * heights[i];
      final double yStart = (size.height - barHeight) / 2;
      final double yEnd = yStart + barHeight;
      canvas.drawLine(Offset(x, yStart), Offset(x, yEnd), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class ChatDataScreen extends StatelessWidget {
  final ChatUser user;

  const ChatDataScreen({required this.user, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cream, // ✅ replaced gray background
      body: Column(
        children: [
          CustomStatusBar(
            title: user.name,
            onBack: () => Navigator.pop(context),
          ),
          Container(
            color: burgundy,
            padding: const EdgeInsets.only(bottom: 10),
            child: Center(
              child: Column(
                children: [
                  Container(
                    width: 70,
                    height: 70,
                    decoration: BoxDecoration(
                      color: grey.withOpacity(0.5),
                      shape: BoxShape.circle,
                      border: Border.all(color: white, width: 2),
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Online',
                    style: TextStyle(color: white, fontSize: 13),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: Container(
              color: white,
              child: ListView(
                reverse: true,
                padding: const EdgeInsets.all(20),
                children: mockMessages.reversed
                    .map((msg) => MessageBubble(message: msg))
                    .toList(),
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: white,
              boxShadow: [
                BoxShadow(
                  color: black.withOpacity(0.1),
                  blurRadius: 10,
                  offset: const Offset(0, -2),
                ),
              ],
            ),
            child: Row(
              children: [
                const Icon(Icons.add_circle_outline, color: grey, size: 28),
                const SizedBox(width: 8),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    decoration: BoxDecoration(
                      color: cream,
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: const TextField(
                      decoration: InputDecoration(
                        hintText: 'Type a message here...',
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                const Icon(Icons.mic, color: burgundy, size: 28),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
