class AppConstants {
  // Personal Details - EDIT THESE WITH YOUR INFORMATION
  static const String name = 'Jahanvi Makwana';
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

  static const String email = 'workwithjhanvi@gmail.com';
  static const String github = 'https://github.com/jhanvi-4103';
  static const String linkedin =
      'www.linkedin.com/in/makwana-jahanvi-83279826a';
  static const String location = 'Ahmedabad, India';

  // Stats
  static const String yearsExperience = '1+';
  static const String projectsCompleted = '4+';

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
      'title': 'Job search App',
      'description':
          'Job seeker Can Search Job, Apply Job and Save Job.Employee can Post Job and Manage Posted Jobs.',
      'image': 'assets/images/project1.png',
      'technologies': ['Flutter', 'Firebase'],
      'github': 'https://github.com/jhanvi-4103/job-search.git',
    },

    {
      'title': 'Weather App',
      'description':
          'Beautiful weather app with animations and 7-day forecasts.',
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
    },
    {
      'title': 'Chat App',
      'description': 'Real-time chat application with chats and media sharing.',
      'image': 'assets/images/project2.png',
      'technologies': ['Flutter', 'Firebase', 'Provider'],
    },
  ];

  // Experience
  static const List<Map<String, dynamic>> experience = [
    {
      'role': 'Jr.Flutter Developer',
      'company': 'Sunbots Innovation LLP',
      'duration': 'September 2025 - Present',
      'description':
          'Developed and maintained  Flutter apps with.',
    },
    {
      'role': 'Mobile Developer Intern',
      'company': 'Muster Dekho',
      'duration': 'January 2025 - June 2025',
      'description':
          'Started mobile development journey, learned Flutter and Dart.',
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
