import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

import 'controller /home_controller.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(
      init: HomeController(),
      builder: (HomeController controller) {
        final isWide = MediaQuery.of(context).size.width > 900;
        return Scaffold(
          backgroundColor: const Color(0xFFF9FAFB),
          appBar: AppBar(
            backgroundColor: Colors.white,
            elevation: 4,
            shadowColor: Colors.black12,
            title: const Text(
              'Bhavya Giniya',
              style: TextStyle(
                fontWeight: FontWeight.w800,
                color: Colors.indigo,
                fontSize: 22,
              ),
            ),
            actions: isWide
                ? [
                    ...['Home', 'Projects', 'Services', 'Skills', 'Contact']
                        .asMap()
                        .entries
                        .map(
                          (entry) => _navButton(
                            entry.value,
                            controller.selectedIndex == entry.key,
                            () =>
                                controller.scrollTo(entry.key * 600, entry.key),
                          ),
                        )
                        .toList(),
                    const Gap(24),
                  ]
                : null,
          ),
          drawer: isWide ? null : _buildDrawer(controller),
          body: SingleChildScrollView(
            controller: controller.scrollController,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _heroSection(isWide),
                const Divider(thickness: 0.5),
                _projectsSection(),
                _servicesSection(),
                _skillsSection(),
                _contactSection(),
                const Gap(60),
                Center(
                  child: Text(
                    '© 2025 Bhavya Giniya — Flutter Developer',
                    style: TextStyle(color: Colors.grey.shade600),
                  ),
                ),
                const Gap(40),
              ],
            ),
          ),
        );
      },
    );
  }

  static Widget _navButton(String title, bool isSelected, VoidCallback onTap) {
    return TextButton(
      onPressed: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: isSelected ? Colors.indigo.shade50 : Colors.transparent,
        ),
        child: Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 16,
            color: isSelected ? Colors.indigo : Colors.black87,
          ),
        ),
      ),
    );
  }

  Drawer _buildDrawer(HomeController controller) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(color: Colors.indigo),
            child: Center(
              child: Text(
                'Bhavya Giniya',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          ...[
            'Home',
            'Projects',
            'Services',
            'Skills',
            'Contact',
          ].map((e) => ListTile(title: Text(e), onTap: () => Get.back())),
        ],
      ),
    );
  }

  Widget _heroSection(bool isWide) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 80, horizontal: 40),
      color: Colors.white,
      child: isWide
          ? Row(
              children: [
                Expanded(child: _heroText()),
                const Gap(40),
                _avatarWidget().animate().scale(duration: 600.ms),
              ],
            )
          : Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _avatarWidget().animate().fadeIn(),
                const Gap(20),
                _heroText(),
              ],
            ),
    );
  }

  Widget _heroText() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AnimatedTextKit(
          animatedTexts: [
            TypewriterAnimatedText(
              "Hi, I'm Bhavya Giniya 👋",
              textStyle: const TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.bold,
                color: Colors.indigo,
              ),
              speed: const Duration(milliseconds: 70),
            ),
          ],
          totalRepeatCount: 1,
        ),
        const Gap(16),
        Text(
          'Flutter Developer | UI/UX Enthusiast | Firebase Expert',
          style: TextStyle(fontSize: 18, color: Colors.grey.shade800),
        ),
        const Gap(24),
        ElevatedButton.icon(
          onPressed: () =>
              launchUrl(Uri.parse('mailto:bhavyaginiya@gmail.com')),
          icon: const Icon(Icons.email_outlined),
          label: const Text('Contact Me'),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.indigo,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
          ),
        ),
      ],
    );
  }

  Widget _projectsSection() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 80, horizontal: 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Recent Projects',
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold,
              color: Colors.indigo,
            ),
          ),
          const Gap(30),
          Wrap(
            spacing: 24,
            runSpacing: 24,
            alignment: WrapAlignment.center,
            children: const [
              ProjectCard(
                title: 'Food Delivery App',
                subtitle: 'Flutter + Firebase + GetX',
              ),
              ProjectCard(
                title: 'E-commerce Store',
                subtitle: 'REST API + Riverpod',
              ),
              ProjectCard(
                title: 'Doctor Appointment System',
                subtitle: 'Flutter + Calendar',
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _servicesSection() {
    return Container(
      color: const Color(0xFFF4F6F8),
      padding: const EdgeInsets.symmetric(vertical: 80, horizontal: 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text(
            'My Services',
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold,
              color: Colors.indigo,
            ),
          ),
          Gap(30),
          Wrap(
            spacing: 20,
            runSpacing: 20,
            children: [
              ServiceTile(
                title: 'App Development',
                desc: 'Cross-platform mobile apps built with Flutter.',
              ),
              ServiceTile(
                title: 'UI/UX to Code',
                desc: 'Pixel-perfect conversion from Figma to Flutter.',
              ),
              ServiceTile(
                title: 'Maintenance',
                desc: 'Performance optimization & feature upgrades.',
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _skillsSection() {
    final skills = [
      'Flutter',
      'Dart',
      'Firebase',
      'REST API',
      'GetX',
      'Riverpod',
      'Figma',
      'GitHub',
    ];
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 80, horizontal: 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Skills',
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold,
              color: Colors.indigo,
            ),
          ),
          const Gap(24),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: skills
                .map(
                  (skill) => Chip(
                    label: Text(skill),
                    labelStyle: const TextStyle(
                      color: Colors.indigo,
                      fontWeight: FontWeight.w600,
                    ),
                    backgroundColor: Colors.indigo.shade50,
                  ).animate().fadeIn(),
                )
                .toList(),
          ),
        ],
      ),
    );
  }

  Widget _contactSection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 100, horizontal: 32),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF3F51B5), Color(0xFF5C6BC0)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Center(
        child: Container(
          padding: const EdgeInsets.all(32),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 16,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Let\'s Connect',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.indigo,
                ),
              ),
              const Gap(16),
              const Text(
                'Have an idea or project in mind?\nLet\'s build something amazing together!',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Colors.black87),
              ),
              const Gap(30),
              Wrap(
                spacing: 20,
                runSpacing: 16,
                alignment: WrapAlignment.center,
                children: [
                  _contactButton(
                    icon: Icons.chat,
                    label: 'WhatsApp',
                    color: Colors.green,
                    url: 'https://wa.me/918780962237',
                  ),
                  _contactButton(
                    icon: Icons.email,
                    label: 'Email',
                    color: Colors.red,
                    url: 'mailto:bhavyaginiya@gmail.com',
                  ),
                  _contactButton(
                    icon: Icons.link,
                    label: 'LinkedIn',
                    color: Colors.blue,
                    url: 'https://www.linkedin.com/in/giniya-bhavya-a1b09a34a',
                  ),
                ],
              ),
            ],
          ),
        ).animate().fadeIn(duration: 800.ms).scale(delay: 200.ms),
      ),
    );
  }

  static Widget _contactButton({
    required IconData icon,
    required String label,
    required Color color,
    required String url,
  }) {
    return InkWell(
      onTap: () => launchUrl(Uri.parse(url)),
      borderRadius: BorderRadius.circular(30),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          color: color.withOpacity(0.1),
          border: Border.all(color: color.withOpacity(0.4)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: color),
            const Gap(8),
            Text(
              label,
              style: TextStyle(
                color: color,
                fontWeight: FontWeight.w600,
                fontSize: 16,
              ),
            ),
          ],
        ),
      ).animate().scale(duration: 400.ms),
    );
  }

  Widget _avatarWidget() {
    return Container(
      width: 180,
      height: 180,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const LinearGradient(
          colors: [Colors.indigo, Colors.blueAccent],
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.indigo.withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: const Center(
        child: Text(
          'BG',
          style: TextStyle(
            fontSize: 48,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

class ProjectCard extends StatelessWidget {
  final String title;
  final String subtitle;
  const ProjectCard({super.key, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 320,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 10,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 140,
              decoration: BoxDecoration(
                color: Colors.indigo.shade50,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Center(
                child: Icon(
                  Icons.phone_android,
                  color: Colors.indigo,
                  size: 48,
                ),
              ),
            ),
            const Gap(12),
            Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
                color: Colors.indigo,
              ),
            ),
            const Gap(6),
            Text(subtitle, style: const TextStyle(fontSize: 14)),
            const Gap(12),
            Row(
              children: [
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.indigo,
                  ),
                  child: const Text(
                    'View',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
                const Gap(8),
                OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.indigo,
                  ),
                  child: const Text('Code'),
                ),
              ],
            ),
          ],
        ),
      ),
    ).animate().fadeIn(duration: 600.ms).slideY(begin: 0.2);
  }
}

class ServiceTile extends StatelessWidget {
  final String title;
  final String desc;
  const ServiceTile({super.key, required this.title, required this.desc});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListTile(
          leading: const Icon(
            Icons.check_circle,
            color: Colors.indigo,
            size: 32,
          ),
          title: Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
          ),
          subtitle: Text(desc),
        ),
      ),
    ).animate().fadeIn(duration: 600.ms).slideY(begin: 0.2);
  }
}
