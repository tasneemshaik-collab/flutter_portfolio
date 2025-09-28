import 'package:flutter/material.dart';

void main() {
  runApp(const PortfolioApp());
}

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Portfolio',
      theme: ThemeData(
        colorSchemeSeed: Colors.indigo,
        useMaterial3: true,
      ),
      home: MainShell(),
    );
  }
}

// -------------------- Main Shell --------------------
class MainShell extends StatefulWidget {
  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    HomePage(),
    const AboutPage(),
    ProjectsPage(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: _pages[_selectedIndex]),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'About'),
          BottomNavigationBarItem(icon: Icon(Icons.work), label: 'Projects'),
        ],
      ),
    );
  }
}

// -------------------- Home Page --------------------
class HomePage extends StatelessWidget {
  final String profileImageUrl =
      'https://drive.google.com/file/d/173h30wvePBxJ3Ow5v6RlL9UKgA2HYE99/view?usp=drive_link';

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
      child: Column(
        children: [
          CircleAvatar(
            radius: 64,
            backgroundImage: NetworkImage(profileImageUrl),
          ),
          const SizedBox(height: 16),
          Text(
            'TASNEEM SHAIK',
            style: Theme.of(context)
                .textTheme
                .headlineSmall
                ?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text('Learn • Build • Ship • Repeat',
              style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 20),
          Text(
            'B.Tech CSE student with a knack for building things that work. From mobile apps to web solutions, I write code that makes a difference.',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 24),
          Wrap(
            spacing: 12,
            runSpacing: 8,
            alignment: WrapAlignment.center,
            children: [
              ElevatedButton.icon(
                onPressed: () {
                  Navigator.of(context).push(MaterialPageRoute(
                    builder: (_) => const AboutPage(),
                  ));
                },
                icon: const Icon(Icons.info_outline),
                label: const Text('About Me'),
              ),
              OutlinedButton.icon(
                onPressed: () {
                  Navigator.of(context).push(MaterialPageRoute(
                    builder: (_) => ProjectsPage(),
                  ));
                },
                icon: const Icon(Icons.work_outline),
                label: const Text('Projects'),
              ),
            ],
          ),
          const SizedBox(height: 28),
          const Divider(thickness: 1),
          const SizedBox(height: 16),
          Align(
            alignment: Alignment.centerLeft,
            child: Text('Key Skills',
                style: Theme.of(context)
                    .textTheme
                    .titleMedium
                    ?.copyWith(fontWeight: FontWeight.bold)),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 6,
            children: const [
              SkillChip('Flutter'),
              SkillChip('Dart'),
              SkillChip('Java'),
              SkillChip('Machine Learning'),
              SkillChip('Git'),
            ],
          ),
        ],
      ),
    );
  }
}

class SkillChip extends StatelessWidget {
  final String text;
  const SkillChip(this.text, {super.key});
  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(text),
      backgroundColor: Theme.of(context).colorScheme.primaryContainer,
    );
  }
}

// -------------------- About Page --------------------
class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About Me')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('About', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 12),
            const Text(
              "Third-year CSE student passionate about coding and problem-solving. Looking for internships to apply skills in real projects.",
            ),
            const SizedBox(height: 18),
            Text('Education',
                style: Theme.of(context)
                    .textTheme
                    .titleMedium
                    ?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const Text('B.Tech in Computer Science — CR RAO AIMSCS (2023 - 2027)'),
          ],
        ),
      ),
    );
  }
}

// -------------------- Projects Page --------------------
class ProjectsPage extends StatelessWidget {
  ProjectsPage({super.key});

  final List<Project> projects = [
    Project(
      title: 'iiit-ai-internship-25',
      subtitle: 'Jupyter Notebook • AI Internship',
      description:
          'Contains notebooks and resources for the IIIT AI Internship 2025 program.',
      tags: ['AI', 'Jupyter', 'Internship'],
    ),
    Project(
      title: 'Retail-Genie',
      subtitle: 'JavaScript • AI Chatbot',
      description:
          'An AI-powered shopping assistant that helps users browse, search, and simulate cart functionality.',
      tags: ['JavaScript', 'AI', 'Chatbot'],
    ),
    Project(
      title: 'devops-lab',
      subtitle: 'DevOps • CI/CD',
      description:
          'A collection of DevOps lab exercises and configurations for hands-on learning.',
      tags: ['DevOps', 'CI/CD', 'Automation'],
    ),
    Project(
      title: 'Codenheimer',
      subtitle: 'Jupyter Notebook • Recommendation System',
      description:
          'A recommendation system that matches users with personalized rewards.',
      tags: ['AI', 'ML', 'Recommendation'],
    ),
    Project(
      title: 'WEATHER',
      subtitle: 'JavaScript • API',
      description:
          'A weather app built with JavaScript fetching real-time weather updates.',
      tags: ['JavaScript', 'API', 'Weather'],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Projects')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: projects.length,
        itemBuilder: (context, index) {
          return ProjectCard(projects[index]);
        },
      ),
    );
  }
}

// -------------------- Project Model & Card --------------------
class Project {
  final String title;
  final String subtitle;
  final String description;
  final List<String> tags;
  Project({
    required this.title,
    required this.subtitle,
    required this.description,
    required this.tags,
  });
}

class ProjectCard extends StatelessWidget {
  final Project project;
  const ProjectCard(this.project, {super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(project.title,
                style: Theme.of(context)
                    .textTheme
                    .titleMedium
                    ?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 6),
            Text(project.subtitle,
                style: Theme.of(context).textTheme.bodySmall),
            const SizedBox(height: 10),
            Text(project.description),
            const SizedBox(height: 10),
            Wrap(
              spacing: 6,
              children:
                  project.tags.map((t) => Chip(label: Text(t))).toList(),
            ),
          ],
        ),
      ),
    );
  }
}
