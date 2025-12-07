class AppConstants {
  // Personal Details - EDIT THESE WITH YOUR INFORMATION
  static const String name = 'Jahan';
  static const String title = 'Flutter Developer';
  static const String subtitle = 'Mobile App Developer | UI/UX Enthusiast';
  
  static const List<String> roles = [
    'Flutter Developer',
    'Mobile App Developer',
    'UI/UX Enthusiast',
    'Problem Solver',
  ];

  static const String aboutMe = '''
I'm a passionate Flutter developer with a keen eye for creating beautiful, 
functional, and user-centered digital experiences. With expertise in 
cross-platform mobile development, I bring ideas to life through clean code 
and stunning interfaces.

I love turning complex problems into simple, elegant solutions. When I'm not 
coding, you'll find me exploring new technologies and contributing to the 
developer community.
''';

  static const String email = 'your.email@example.com';
  static const String github = 'https://github.com/yourusername';
  static const String linkedin = 'https://linkedin.com/in/yourusername';
  static const String twitter = 'https://twitter.com/yourusername';
  static const String location = 'Your City, Country';

  // Stats
  static const String yearsExperience = '3+';
  static const String projectsCompleted = '20+';
  static const String happyClients = '15+';
  static const String coffeeCups = '500+';

  // Skills
  static const List<Map<String, dynamic>> skills = [
    {'name': 'Flutter', 'level': 0.95, 'icon': 'flutter'},
    {'name': 'Dart', 'level': 0.90, 'icon': 'dart'},
    {'name': 'Firebase', 'level': 0.85, 'icon': 'firebase'},
    {'name': 'REST APIs', 'level': 0.88, 'icon': 'api'},
    {'name': 'Git', 'level': 0.85, 'icon': 'git'},
    {'name': 'UI/UX Design', 'level': 0.80, 'icon': 'design'},
    {'name': 'State Management', 'level': 0.90, 'icon': 'state'},
    {'name': 'Clean Architecture', 'level': 0.85, 'icon': 'architecture'},
  ];

  // Projects
  static const List<Map<String, dynamic>> projects = [
    {
      'title': 'E-Commerce App',
      'description': 'A full-featured shopping app with cart, payments, and order tracking.',
      'image': 'assets/images/project1.png',
      'technologies': ['Flutter', 'Firebase', 'Stripe'],
      'github': 'https://github.com/yourusername/ecommerce-app',
      'demo': 'https://play.google.com/store/apps/details?id=com.example',
    },
    {
      'title': 'Task Manager',
      'description': 'Productivity app with reminders, categories, and cloud sync.',
      'image': 'assets/images/project2.png',
      'technologies': ['Flutter', 'SQLite', 'Provider'],
      'github': 'https://github.com/yourusername/task-manager',
      'demo': '',
    },
    {
      'title': 'Weather App',
      'description': 'Beautiful weather app with animations and 7-day forecasts.',
      'image': 'assets/images/project3.png',
      'technologies': ['Flutter', 'REST API', 'Lottie'],
      'github': 'https://github.com/yourusername/weather-app',
      'demo': '',
    },
    {
      'title': 'Social Media App',
      'description': 'Social platform with posts, stories, and real-time chat.',
      'image': 'assets/images/project4.png',
      'technologies': ['Flutter', 'Firebase', 'WebSocket'],
      'github': 'https://github.com/yourusername/social-app',
      'demo': '',
    },
  ];

  // Experience
  static const List<Map<String, dynamic>> experience = [
    {
      'role': 'Senior Flutter Developer',
      'company': 'Tech Company',
      'duration': '2022 - Present',
      'description': 'Leading mobile development team, building scalable Flutter applications.',
    },
    {
      'role': 'Flutter Developer',
      'company': 'Startup Inc',
      'duration': '2021 - 2022',
      'description': 'Developed and maintained multiple Flutter apps with 100k+ downloads.',
    },
    {
      'role': 'Mobile Developer Intern',
      'company': 'Digital Agency',
      'duration': '2020 - 2021',
      'description': 'Started mobile development journey, learned Flutter and Dart.',
    },
  ];

  // Section IDs for navigation
  static const String heroId = 'hero';
  static const String aboutId = 'about';
  static const String skillsId = 'skills';
  static const String projectsId = 'projects';
  static const String experienceId = 'experience';
  static const String contactId = 'contact';
}
