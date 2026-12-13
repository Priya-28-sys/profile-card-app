
import 'package:flutter/material.dart';

const Color violet = Color(0xFF6956B8);
const Color dark = Color(0xFF29264A);
const Color lavender = Color(0xFFF1EDFC);
const Color muted = Color(0xFF77758B);

void main() {
  runApp(const ProfileCardApp());
}

class ProfileCardApp extends StatelessWidget {
  const ProfileCardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Priya | Personal Portfolio',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF7F6FC),
      ),
      home: const ProfilePage(),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 28,
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 760),
              child: Column(
                children: [
                  // Top branding
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'MY PROFILE',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          letterSpacing: 2,
                          color: dark,
                        ),
                      ),
                      Icon(
                        Icons.auto_awesome,
                        color: violet,
                        size: 23,
                      ),
                    ],
                  ),

                  const SizedBox(height: 22),

                  // Main profile card
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: [
                        BoxShadow(
                          color: violet.withOpacity(0.10),
                          blurRadius: 35,
                          offset: const Offset(0, 14),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        // Profile header
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.fromLTRB(
                            24, 36, 24, 32,
                          ),
                          decoration: const BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Color(0xFF30295F),
                                Color(0xFF6554AD),
                                Color(0xFFAA92DF),
                              ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.vertical(
                              top: Radius.circular(30),
                            ),
                          ),
                          child: Column(
                            children: [
                              // Circular avatar
                              Container(
                                padding: const EdgeInsets.all(5),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: Colors.white70,
                                    width: 2,
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.2),
                                      blurRadius: 18,
                                      offset: const Offset(0, 8),
                                    ),
                                  ],
                                ),
                              child: const CircleAvatar(
  radius: 65,
  backgroundColor: Colors.white,
  child: CircleAvatar(
    radius: 61,
    backgroundColor: Color(0xFFEAE4FC),
    child: Text(
      'PT',
      style: TextStyle(
        fontSize: 36,
        fontWeight: FontWeight.bold,
        color: Color(0xFF55469D),
      ),
    ),
  ),
),
                              ),

                              const SizedBox(height: 22),

                              const Text(
                                'PRIYA T',
                                style: TextStyle(
                                  fontSize: 29,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                  letterSpacing: 2,
                                ),
                              ),

                              const SizedBox(height: 8),

                              const Text(
                                'Flutter Development Intern',
                                style: TextStyle(
                                  fontSize: 15,
                                  color: Color(0xFFEDE9FF),
                                ),
                              ),

                              const SizedBox(height: 17),

                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 17,
                                  vertical: 9,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.17),
                                  borderRadius: BorderRadius.circular(30),
                                  border: Border.all(
                                    color: Colors.white30,
                                  ),
                                ),
                                child: const Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      Icons.circle,
                                      size: 9,
                                      color: Color(0xFF83F3B4),
                                    ),
                                    SizedBox(width: 9),
                                    Text(
                                      'Open to learning & opportunities',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              const SizedBox(height: 20),

                              const Text(
                                'Curious mind. Creative thinking. '
                                'Continuous learning.',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 13,
                                  height: 1.6,
                                ),
                              ),
                            ],
                          ),
                        ),

                        // Main content
                        Padding(
                          padding: const EdgeInsets.all(26),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SectionHeading(
                                number: '01',
                                title: 'ABOUT ME',
                              ),

                              const SizedBox(height: 14),

                              const Text(
                                'An enthusiastic technology learner '
                                'interested in software development, '
                                'creative problem-solving and building '
                                'meaningful digital experiences.',
                                style: TextStyle(
                                  fontSize: 14,
                                  height: 1.8,
                                  color: muted,
                                ),
                              ),

                              const SizedBox(height: 30),

                              const SectionHeading(
                                number: '02',
                                title: 'MY SKILLS',
                              ),

                              const SizedBox(height: 16),

                              const Wrap(
                                spacing: 11,
                                runSpacing: 12,
                                children: [
                                  SkillCard(
                                    icon: Icons.code,
                                    label: 'Dart',
                                  ),
                                  SkillCard(
                                    icon: Icons.phone_android,
                                    label: 'Flutter',
                                  ),
                                  SkillCard(
                                    icon: Icons.palette_outlined,
                                    label: 'UI Design',
                                  ),
                                  SkillCard(
                                    icon: Icons.lightbulb_outline,
                                    label: 'Problem Solving',
                                  ),
                                  SkillCard(
                                    icon: Icons.web_outlined,
                                    label: 'Web Development',
                                  ),
                                ],
                              ),

                              const SizedBox(height: 30),

                              const SectionHeading(
                                number: '03',
                                title: 'CONTACT ME',
                              ),

                              const SizedBox(height: 16),

                              // Reusable ContactRow widget
                              const ContactRow(
                                icon: Icons.email_outlined,
                                label: 'EMAIL ADDRESS',
                                value: 'priya@gmail.com',
                              ),

                              const ContactRow(
                                icon: Icons.phone_outlined,
                                label: 'PHONE NUMBER',
                                value: '123-456-7890',
                              ),

                              const ContactRow(
                                icon: Icons.location_on_outlined,
                                label: 'LOCATION',
                                value: 'Tamil Nadu, India',
                              ),

                              const SizedBox(height: 18),

                              // Learning focus
                              Container(
                                width: double.infinity,
                                padding: const EdgeInsets.all(20),
                                decoration: BoxDecoration(
                                  gradient: const LinearGradient(
                                    colors: [
                                      Color(0xFFF4F0FF),
                                      Color(0xFFECE8FC),
                                    ],
                                  ),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: const Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Icon(
                                          Icons.auto_awesome,
                                          color: violet,
                                        ),
                                        SizedBox(width: 10),
                                        Text(
                                          'CURRENTLY EXPLORING',
                                          style: TextStyle(
                                            color: violet,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 12,
                                            letterSpacing: 1,
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 12),
                                    Text(
                                      'Flutter Development & '
                                      'Creative UI Design',
                                      style: TextStyle(
                                        color: dark,
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    SizedBox(height: 7),
                                    Text(
                                      'Learning, experimenting and '
                                      'turning ideas into applications.',
                                      style: TextStyle(
                                        color: muted,
                                        fontSize: 13,
                                        height: 1.6,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              const SizedBox(height: 28),

                              const Divider(
                                color: Color(0xFFEEEEF3),
                              ),

                              const SizedBox(height: 18),

                              const Center(
                                child: Column(
                                  children: [
                                    Text(
                                      'MADE WITH FLUTTER',
                                      style: TextStyle(
                                        fontSize: 10,
                                        letterSpacing: 2,
                                        color: muted,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    SizedBox(height: 10),
                                    Icon(
                                      Icons.favorite,
                                      color: violet,
                                      size: 19,
                                    ),
                                    SizedBox(height: 7),
                                    Text(
                                      '© 2026 Priya T',
                                      style: TextStyle(
                                        color: muted,
                                        fontSize: 11,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  const Text(
                    'A LITTLE PROFILE, A LOT OF POSSIBILITIES.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 10,
                      letterSpacing: 1.5,
                      color: muted,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// Reusable section heading
class SectionHeading extends StatelessWidget {
  final String number;
  final String title;

  const SectionHeading({
    super.key,
    required this.number,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          number,
          style: const TextStyle(
            color: Color(0xFFB2A2E0),
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(width: 10),
        Text(
          title,
          style: const TextStyle(
            color: dark,
            fontSize: 13,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.5,
          ),
        ),
      ],
    );
  }
}

// Reusable skill card
class SkillCard extends StatelessWidget {
  final IconData icon;
  final String label;

  const SkillCard({
    super.key,
    required this.icon,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 12,
      ),
      decoration: BoxDecoration(
        color: lavender,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: const Color(0xFFE5DFF7),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            color: violet,
            size: 17,
          ),
          const SizedBox(width: 8),
          Text(
            label,
            style: const TextStyle(
              color: dark,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

// Reusable contact information row
class ContactRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const ContactRow({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: const Color(0xFFFAF9FD),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFFEFEDF5),
        ),
      ),
      child: Row(
        children: [
          Container(
            height: 44,
            width: 44,
            decoration: BoxDecoration(
              color: lavender,
              borderRadius: BorderRadius.circular(13),
            ),
            child: Icon(
              icon,
              color: violet,
              size: 21,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 10,
                    color: muted,
                    letterSpacing: 1,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 13,
                    color: dark,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
