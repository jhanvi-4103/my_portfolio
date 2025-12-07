import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../core/utils/responsive.dart';
import '../common/gradient_text.dart';
import '../common/skill_bar.dart';

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isMobile = Responsive.isMobile(context);

    return Container(
      key: GlobalObjectKey('section_${AppConstants.skillsId}'),
      padding: Responsive.sectionPadding(context),
      color: isDark
          ? AppColors.darkSurface
          : AppColors.lightCard.withOpacity(0.5),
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

              // Skills Content
              isMobile
                  ? Column(
                      children: [
                        _SkillBarsSection(isDark: isDark),
                        const SizedBox(height: 50),
                        _SkillIconsSection(isDark: isDark),
                      ],
                    )
                  : Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: _SkillBarsSection(isDark: isDark),
                        ),
                        const SizedBox(width: 60),
                        Expanded(
                          child: _SkillIconsSection(isDark: isDark),
                        ),
                      ],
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
          text: 'My Skills',
          style: TextStyle(
            fontSize: Responsive.value(context, mobile: 36, desktop: 48),
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'Technologies I work with',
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

class _SkillBarsSection extends StatelessWidget {
  final bool isDark;

  const _SkillBarsSection({required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Technical Expertise',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w700,
            color: isDark
                ? AppColors.darkTextPrimary
                : AppColors.lightTextPrimary,
          ),
        ),
        const SizedBox(height: 30),
        ...AppConstants.skills.asMap().entries.map((entry) {
          final skill = entry.value;
          return Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: SkillBar(
              name: skill['name'],
              level: skill['level'],
            ),
          )
              .animate()
              .fadeIn(
                delay: Duration(milliseconds: entry.key * 100),
                duration: 600.ms,
              )
              .slideX(begin: -0.1, end: 0);
        }),
      ],
    );
  }
}

class _SkillIconsSection extends StatelessWidget {
  final bool isDark;

  const _SkillIconsSection({required this.isDark});

  @override
  Widget build(BuildContext context) {
    final techStack = [
      {'name': 'Flutter', 'icon': Icons.flutter_dash},
      {'name': 'Dart', 'icon': Icons.code},
      {'name': 'Firebase', 'icon': Icons.local_fire_department},
      {'name': 'Git', 'icon': Icons.merge_type},
      {'name': 'REST API', 'icon': Icons.api},
      {'name': 'SQL', 'icon': Icons.storage},
      {'name': 'VS Code', 'icon': Icons.terminal},
      {'name': 'Figma', 'icon': Icons.design_services},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Tech Stack',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w700,
            color: isDark
                ? AppColors.darkTextPrimary
                : AppColors.lightTextPrimary,
          ),
        ),
        const SizedBox(height: 30),
        Wrap(
          spacing: 16,
          runSpacing: 16,
          children: techStack.asMap().entries.map((entry) {
            final tech = entry.value;
            return _TechCard(
              name: tech['name'] as String,
              icon: tech['icon'] as IconData,
              isDark: isDark,
              delay: entry.key * 80,
            );
          }).toList(),
        ),
      ],
    );
  }
}

class _TechCard extends StatefulWidget {
  final String name;
  final IconData icon;
  final bool isDark;
  final int delay;

  const _TechCard({
    required this.name,
    required this.icon,
    required this.isDark,
    required this.delay,
  });

  @override
  State<_TechCard> createState() => _TechCardState();
}

class _TechCardState extends State<_TechCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        decoration: BoxDecoration(
          color: widget.isDark ? AppColors.darkCard : AppColors.lightSurface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: _isHovered
                ? AppColors.primaryPurple
                : (widget.isDark
                    ? AppColors.darkBorder
                    : AppColors.lightBorder),
            width: _isHovered ? 2 : 1,
          ),
          boxShadow: _isHovered
              ? [
                  BoxShadow(
                    color: AppColors.primaryPurple.withOpacity(0.2),
                    blurRadius: 15,
                    offset: const Offset(0, 5),
                  ),
                ]
              : null,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              widget.icon,
              size: 24,
              color: _isHovered
                  ? AppColors.primaryPurple
                  : (widget.isDark
                      ? AppColors.darkTextSecondary
                      : AppColors.lightTextSecondary),
            ),
            const SizedBox(width: 12),
            Text(
              widget.name,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: _isHovered
                    ? AppColors.primaryPurple
                    : (widget.isDark
                        ? AppColors.darkTextPrimary
                        : AppColors.lightTextPrimary),
              ),
            ),
          ],
        ),
      ),
    )
        .animate()
        .fadeIn(
          delay: Duration(milliseconds: widget.delay),
          duration: 400.ms,
        )
        .scale(begin: const Offset(0.9, 0.9), end: const Offset(1, 1));
  }
}
