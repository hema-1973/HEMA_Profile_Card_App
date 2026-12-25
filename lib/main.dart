
import 'package:flutter/material.dart';

void main() {
  runApp(const HemaProfileApp());
}

class HemaProfileApp extends StatelessWidget {
  const HemaProfileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'HEMA.DEV',
      theme: ThemeData.dark(),
      home: const ProfileScreen(),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF080B18),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 380),
              child: Column(
                children: [
                  const SizedBox(height: 25),

                  // APP BRANDING
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.code,
                        color: Color(0xFFB58AFF),
                        size: 27,
                      ),
                      SizedBox(width: 10),
                      Text(
                        'HEMA.DEV',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 3,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 8),

                  const Text(
                    'DIGITAL IDENTITY CARD',
                    style: TextStyle(
                      color: Color(0xFFAAA5C8),
                      fontSize: 11,
                      letterSpacing: 3,
                    ),
                  ),

                  const SizedBox(height: 35),

                  // PROFILE CARD
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(25),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [
                          Color(0xFF29204D),
                          Color(0xFF15182D),
                          Color(0xFF101526),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(28),
                      border: Border.all(
                        color: const Color(0xFF7958C8),
                        width: 1,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF7958C8)
                              .withOpacity(0.2),
                          blurRadius: 25,
                          spreadRadius: 2,
                        ),
                      ],
                    ),

                    child: Column(
                      children: [
                        // ONLINE STATUS
                        const Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Icon(
                              Icons.circle,
                              color: Color(0xFF65E6A5),
                              size: 9,
                            ),
                            SizedBox(width: 7),
                            Text(
                              'AVAILABLE TO CONNECT',
                              style: TextStyle(
                                fontSize: 9,
                                color: Color(0xFF65E6A5),
                                letterSpacing: 1,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 25),

                        // AVATAR
                        Container(
                          padding: const EdgeInsets.all(5),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: const Color(0xFFB58AFF),
                              width: 2,
                            ),
                          ),
                          child: const CircleAvatar(
                            radius: 48,
                            backgroundColor: Color(0xFF7655B9),
                            child: Text(
                              'HR',
                              style: TextStyle(
                                fontSize: 32,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 20),

                        // NAME
                        const Text(
                          'Hema R',
                          style: TextStyle(
                            fontSize: 29,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),

                        const SizedBox(height: 8),

                        const Text(
                          'Aspiring Software Engineer',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 14,
                            color: Color(0xFFC4A8FF),
                            fontWeight: FontWeight.w500,
                          ),
                        ),

                        const SizedBox(height: 6),

                        const Text(
                          'AI Enthusiast | CSE Student',
                          style: TextStyle(
                            fontSize: 12,
                            color: Color(0xFFB4B5C9),
                          ),
                        ),

                        const SizedBox(height: 28),

                        Container(
                          height: 1,
                          color: Colors.white12,
                        ),

                        const SizedBox(height: 20),

                        // CONTACT DETAILS
                        const ContactRow(
                          icon: Icons.email_outlined,
                          title: 'EMAIL',
                          value: 'hemarvnr@gmail.com',
                        ),

                        const SizedBox(height: 17),

                        const ContactRow(
                          icon: Icons.phone_outlined,
                          title: 'PHONE',
                          value: '+91 63838 21796',
                        ),

                        const SizedBox(height: 17),

                        const ContactRow(
                          icon: Icons.location_on_outlined,
                          title: 'LOCATION',
                          value: 'Virudhunagar, Tamil Nadu',
                        ),

                        const SizedBox(height: 25),

                        // TAGLINE
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(
                            vertical: 14,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFF7958C8)
                                .withOpacity(0.15),
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: const Text(
                            'BUILD  •  LEARN  •  INNOVATE',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Color(0xFFD1B9FF),
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 2,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 25),

                  const Text(
                    'MY JOURNEY STARTS WITH ONE LINE OF CODE.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 9,
                      color: Color(0xFF777B99),
                      letterSpacing: 1,
                    ),
                  ),

                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// REUSABLE CONTACT ROW WIDGET

class ContactRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const ContactRow({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          height: 43,
          width: 43,
          decoration: BoxDecoration(
            color: const Color(0xFF7958C8).withOpacity(0.2),
            borderRadius: BorderRadius.circular(13),
          ),
          child: Icon(
            icon,
            color: const Color(0xFFC4A8FF),
            size: 21,
          ),
        ),

        const SizedBox(width: 14),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: Color(0xFF9295B0),
                  fontSize: 9,
                  letterSpacing: 1.5,
                ),
              ),

              const SizedBox(height: 5),

              Text(
                value,
                softWrap: true,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
