import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../routes/route_helpers.dart';

void main() {
  runApp(const PortfolioApp());
}

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bhavya Giniya - Flutter Developer',
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        useMaterial3: true,
        textTheme: const TextTheme(
          headlineSmall: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          titleLarge: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
          bodyMedium: TextStyle(fontSize: 16),
        ),
      ),
      initialRoute: RouteHelpers.homeScreen,
      // getPages: RouteHelpers.routes,
      locale: Locale('en', 'US'),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollTo(double position) {
    _scrollController.animateTo(
      position,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width > 800;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Bhavya Giniya'),
        actions: isWide
            ? [
                TextButton(
                  onPressed: () => _scrollTo(0),
                  child: const Text(
                    'Home',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
                TextButton(
                  onPressed: () => _scrollTo(600),
                  child: const Text(
                    'Projects',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
                TextButton(
                  onPressed: () => _scrollTo(1200),
                  child: const Text(
                    'Services',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
                TextButton(
                  onPressed: () => _scrollTo(1800),
                  child: const Text(
                    'Contact',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ]
            : null,
      ),
      drawer: isWide
          ? null
          : Drawer(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  const DrawerHeader(child: Text('Menu')),
                  ListTile(
                    title: const Text('Home'),
                    onTap: () => Navigator.pop(context),
                  ),
                  ListTile(
                    title: const Text('Projects'),
                    onTap: () => Navigator.pop(context),
                  ),
                  ListTile(
                    title: const Text('Services'),
                    onTap: () => Navigator.pop(context),
                  ),
                  ListTile(
                    title: const Text('Contact'),
                    onTap: () => Navigator.pop(context),
                  ),
                ],
              ),
            ),
      body: SingleChildScrollView(
        controller: _scrollController,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Home / Hero
            Container(
              padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 24),
              color: Colors.indigo.shade50,
              child: isWide ? _buildWideHero() : _buildNarrowHero(),
            ),

            // Projects
            Container(
              key: const Key('projects'),
              padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Projects',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 16,
                    runSpacing: 16,
                    children: const [
                      ProjectCard(
                        title: 'Food Delivery App',
                        subtitle:
                            'Flutter + Firebase, Login, Cart, Order Tracking',
                      ),
                      ProjectCard(
                        title: 'E-commerce App',
                        subtitle: 'GetX + REST API, Product Listing, Cart',
                      ),
                      ProjectCard(
                        title: 'Appointment Booking',
                        subtitle: 'Riverpod + Calendar, Admin Panel',
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Services
            Container(
              key: const Key('services'),
              padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 24),
              color: Colors.grey.shade50,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'Services',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 12),
                  ServiceTile(
                    title: 'Full App Development',
                    desc: 'Android & iOS apps with Firebase / REST APIs',
                  ),
                  ServiceTile(
                    title: 'UI/UX Implementation',
                    desc: 'Pixel-perfect UI using Figma designs',
                  ),
                  ServiceTile(
                    title: 'Maintenance & Bug Fixes',
                    desc: 'Fast turnaround and reliable support',
                  ),
                ],
              ),
            ),

            // Contact
            Container(
              key: const Key('contact'),
              padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Contact',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'I am available for local freelance work in Ahmedabad (India).',
                    style: TextStyle(fontSize: 16),
                  ),
                  const SizedBox(height: 12),
                  const ContactRow(label: 'WhatsApp', value: '+91 8780962237'),
                  const ContactRow(
                    label: 'Email',
                    value: 'bhavyaginiya@gmail.com',
                  ),
                  const ContactRow(
                    label: 'LinkedIn',
                    value:
                        'https://www.linkedin.com/in/giniya-bhavya-a1b09a34a',
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton.icon(
                    onPressed: () async {
                      final uri = Uri.parse(
                        'mailto:bhavyaginiya@gmail.com?subject=Project%20inquiry',
                      );
                      if (await canLaunchUrl(uri)) {
                        await launchUrl(uri);
                      }
                    },
                    icon: const Icon(Icons.email),
                    label: const Text('Email me'),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 40),
            Center(
              child: Text(
                '© ${2025} Bhavya Giniya',
                style: const TextStyle(color: Colors.grey),
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildWideHero() {
    return Row(
      children: [
        Expanded(
          flex: 2,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                'Hi, I\'m Bhavya Giniya',
                style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 12),
              Text(
                'Flutter Developer from Ahmedabad. I build Android & iOS apps using Flutter, Firebase, and REST APIs.',
                style: TextStyle(fontSize: 18),
              ),
              SizedBox(height: 20),
            ],
          ),
        ),
        Expanded(flex: 1, child: Center(child: _buildAvatar())),
      ],
    );
  }

  Widget _buildNarrowHero() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        _buildAvatar(),
        const SizedBox(height: 16),
        const Text(
          'Hi, I\'m Bhavya Giniya',
          style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        const Text(
          'Flutter Developer from Ahmedabad. I build Android & iOS apps using Flutter, Firebase, and REST APIs.',
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildAvatar() {
    return Container(
      width: 140,
      height: 140,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.indigo.shade200,
      ),
      child: const Center(
        child: Text(
          'BG',
          style: TextStyle(
            fontSize: 36,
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
    return SizedBox(
      width: 300,
      child: Card(
        elevation: 2,
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 140,
                color: Colors.grey.shade200,
                child: const Center(child: Icon(Icons.phone_android, size: 48)),
              ),
              const SizedBox(height: 8),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 6),
              Text(subtitle, style: const TextStyle(fontSize: 14)),
              const SizedBox(height: 8),
              Row(
                children: [
                  ElevatedButton(onPressed: () {}, child: const Text('View')),
                  const SizedBox(width: 8),
                  OutlinedButton(onPressed: () {}, child: const Text('Code')),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ServiceTile extends StatelessWidget {
  final String title;
  final String desc;
  const ServiceTile({super.key, required this.title, required this.desc});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: const Icon(Icons.check_circle_outline),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
      subtitle: Text(desc),
    );
  }
}

class ContactRow extends StatelessWidget {
  final String label;
  final String value;
  const ContactRow({super.key, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        children: [
          Text('$label: ', style: const TextStyle(fontWeight: FontWeight.w600)),
          Expanded(
            child: GestureDetector(
              onTap: () async {
                final uri = Uri.parse(
                  value.startsWith('http')
                      ? value
                      : 'https://wa.me/${value.replaceAll('+', '').replaceAll(' ', '')}',
                );
                if (await canLaunchUrl(uri)) await launchUrl(uri);
              },
              child: Text(
                value,
                style: const TextStyle(decoration: TextDecoration.underline),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
