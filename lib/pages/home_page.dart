import 'package:flutter/material.dart';
import '../widgets/sections/navbar.dart';
import '../widgets/sections/hero_section.dart';
import '../widgets/sections/about_section.dart';
import '../widgets/sections/skills_section.dart';
import '../widgets/sections/projects_section.dart';
import '../widgets/sections/experience_section.dart';
import '../widgets/sections/contact_section.dart';
import '../widgets/sections/footer.dart';
import '../core/constants/app_colors.dart';

class HomePage extends StatefulWidget {
  final bool isDarkMode;
  final VoidCallback onThemeToggle;

  const HomePage({
    super.key,
    required this.isDarkMode,
    required this.onThemeToggle,
  });

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ScrollController _scrollController = ScrollController();
  bool _showBackToTop = false;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    final showButton = _scrollController.offset > 500;
    if (showButton != _showBackToTop) {
      setState(() => _showBackToTop = showButton);
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: Stack(
        children: [
          // Main content
          CustomScrollView(
            controller: _scrollController,
            slivers: [
              // Sticky Navbar
              SliverAppBar(
                floating: true,
                snap: true,
                elevation: 0,
                backgroundColor: Colors.transparent,
                toolbarHeight: 80,
                flexibleSpace: Navbar(
                  scrollController: _scrollController,
                  isDarkMode: widget.isDarkMode,
                  onThemeToggle: widget.onThemeToggle,
                ),
              ),

              // Sections
              SliverToBoxAdapter(
                child: Column(
                  children: [
                    const HeroSection(),
                    const AboutSection(),
                    const SkillsSection(),
                    const ProjectsSection(),
                    const ExperienceSection(),
                    const ContactSection(),
                    Footer(scrollController: _scrollController),
                  ],
                ),
              ),
            ],
          ),

          // Floating back to top button (mobile)
          AnimatedPositioned(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            bottom: _showBackToTop ? 30 : -60,
            right: 20,
            child: _FloatingBackToTop(
              onPressed: () {
                _scrollController.animateTo(
                  0,
                  duration: const Duration(milliseconds: 800),
                  curve: Curves.easeInOutCubic,
                );
              },
              isDark: isDark,
            ),
          ),
        ],
      ),
    );
  }
}

class _FloatingBackToTop extends StatefulWidget {
  final VoidCallback onPressed;
  final bool isDark;

  const _FloatingBackToTop({
    required this.onPressed,
    required this.isDark,
  });

  @override
  State<_FloatingBackToTop> createState() => _FloatingBackToTopState();
}

class _FloatingBackToTopState extends State<_FloatingBackToTop> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: widget.onPressed,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            gradient: AppColors.primaryGradient,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: AppColors.primaryPurple.withOpacity(_isHovered ? 0.5 : 0.3),
                blurRadius: _isHovered ? 20 : 15,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: const Icon(
            Icons.keyboard_arrow_up_rounded,
            color: Colors.white,
            size: 28,
          ),
        ),
      ),
    );
  }
}
