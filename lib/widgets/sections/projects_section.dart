import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../core/utils/responsive.dart';
import '../common/gradient_text.dart';
import '../common/project_card.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  void _launchUrl(String url) async {
    if (url.isEmpty) return;
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isMobile = Responsive.isMobile(context);
    final isTablet = Responsive.isTablet(context);

    int crossAxisCount = 2;
    if (isMobile) crossAxisCount = 1;
    if (isTablet) crossAxisCount = 2;

    return Container(
      key: GlobalObjectKey('section_${AppConstants.projectsId}'),
      padding: Responsive.sectionPadding(context),
      child: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: Responsive.contentMaxWidth(context),
          ),
          child: Column(
            children: [
              // Section Title
              _SectionTitle(),

              const SizedBox(height: 60),

              // Projects Grid
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: crossAxisCount,
                  crossAxisSpacing: 30,
                  mainAxisSpacing: 30,
                  childAspectRatio: isMobile ? 1.0 : 0.85,
                ),
                itemCount: AppConstants.projects.length,
                itemBuilder: (context, index) {
                  final project = AppConstants.projects[index];
                  return ProjectCard(
                    title: project['title'],
                    description: project['description'],
                    technologies: List<String>.from(project['technologies']),
                    githubUrl: project['github'],
                    demoUrl: project['demo'],
                    onGithubTap: () => _launchUrl(project['github']),
                    onDemoTap: () => _launchUrl(project['demo']),
                  )
                      .animate()
                      .fadeIn(
                        delay: Duration(milliseconds: index * 150),
                        duration: 600.ms,
                      )
                      .slideY(begin: 0.2, end: 0);
                },
              ),

              const SizedBox(height: 50),

              // View All Button
              _ViewAllButton(
                onPressed: () => _launchUrl(AppConstants.github),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      children: [
        GradientText(
          text: 'My Projects',
          style: TextStyle(
            fontSize: Responsive.value(context, mobile: 36, desktop: 48),
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'Some of my recent work',
          style: TextStyle(
            fontSize: 18,
            color: isDark
                ? AppColors.darkTextSecondary
                : AppColors.lightTextSecondary,
          ),
        ),
        const SizedBox(height: 16),
        Container(
          width: 60,
          height: 4,
          decoration: BoxDecoration(
            gradient: AppColors.primaryGradient,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
      ],
    );
  }
}

class _ViewAllButton extends StatefulWidget {
  final VoidCallback onPressed;

  const _ViewAllButton({required this.onPressed});

  @override
  State<_ViewAllButton> createState() => _ViewAllButtonState();
}

class _ViewAllButtonState extends State<_ViewAllButton> {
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
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
          decoration: BoxDecoration(
            border: Border.all(
              color: AppColors.primaryPurple,
              width: 2,
            ),
            borderRadius: BorderRadius.circular(12),
            color: _isHovered
                ? AppColors.primaryPurple.withOpacity(0.1)
                : Colors.transparent,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'View All on GitHub',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppColors.primaryPurple,
                ),
              ),
              const SizedBox(width: 8),
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                transform: Matrix4.translationValues(
                  _isHovered ? 5 : 0,
                  0,
                  0,
                ),
                child: Icon(
                  Icons.arrow_forward_rounded,
                  color: AppColors.primaryPurple,
                  size: 20,
                ),
              ),
            ],
          ),
        ),
      ),
    )
        .animate()
        .fadeIn(delay: 800.ms, duration: 600.ms);
  }
}
