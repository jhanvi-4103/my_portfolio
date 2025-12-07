import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../core/utils/responsive.dart';
import '../common/gradient_text.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isMobile = Responsive.isMobile(context);

    return Container(
      key: GlobalObjectKey('section_${AppConstants.aboutId}'),
      padding: Responsive.sectionPadding(context),
      child: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: Responsive.contentMaxWidth(context),
          ),
          child: Column(
            children: [
              // Section Title
              _SectionTitle(
                title: 'About Me',
                subtitle: 'Get to know me better',
              ),

              const SizedBox(height: 60),

              // Content
              isMobile
                  ? Column(
                      children: [
                        _ProfileImage(isDark: isDark),
                        const SizedBox(height: 40),
                        _AboutContent(isDark: isDark),
                      ],
                    )
                  : Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          flex: 2,
                          child: _ProfileImage(isDark: isDark),
                        ),
                        const SizedBox(width: 60),
                        Expanded(
                          flex: 3,
                          child: _AboutContent(isDark: isDark),
                        ),
                      ],
                    ),

              const SizedBox(height: 60),

              // Stats
              _StatsRow(isDark: isDark, isMobile: isMobile),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;
  final String subtitle;

  const _SectionTitle({
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      children: [
        GradientText(
          text: title,
          style: TextStyle(
            fontSize: Responsive.value(context, mobile: 36, desktop: 48),
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          subtitle,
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

class _ProfileImage extends StatefulWidget {
  final bool isDark;

  const _ProfileImage({required this.isDark});

  @override
  State<_ProfileImage> createState() => _ProfileImageState();
}

class _ProfileImageState extends State<_ProfileImage> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        transform: Matrix4.identity()
          ..rotateZ(_isHovered ? 0.02 : 0),
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Background decoration
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              width: 280,
              height: 280,
              transform: Matrix4.identity()
                ..translate(_isHovered ? 15.0 : 10.0, _isHovered ? 15.0 : 10.0),
              decoration: BoxDecoration(
                gradient: AppColors.primaryGradient,
                borderRadius: BorderRadius.circular(30),
              ),
            ),
            // Profile image container
            Container(
              width: 280,
              height: 280,
              decoration: BoxDecoration(
                color: widget.isDark ? AppColors.darkCard : AppColors.lightCard,
                borderRadius: BorderRadius.circular(30),
                border: Border.all(
                  color: widget.isDark
                      ? AppColors.darkBorder
                      : AppColors.lightBorder,
                  width: 2,
                ),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(28),
                child: Icon(
                  Icons.person,
                  size: 120,
                  color: widget.isDark
                      ? AppColors.darkTextSecondary
                      : AppColors.lightTextSecondary,
                ),
              ),
            ),
          ],
        ),
      ),
    )
        .animate()
        .fadeIn(duration: 600.ms)
        .slideX(begin: -0.2, end: 0, duration: 600.ms);
  }
}

class _AboutContent extends StatelessWidget {
  final bool isDark;

  const _AboutContent({required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Who Am I?',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.w700,
            color: isDark ? AppColors.darkTextPrimary : AppColors.lightTextPrimary,
          ),
        ),
        const SizedBox(height: 20),
        Text(
          AppConstants.aboutMe,
          style: TextStyle(
            fontSize: 17,
            height: 1.8,
            color: isDark
                ? AppColors.darkTextSecondary
                : AppColors.lightTextSecondary,
          ),
        ),
        const SizedBox(height: 30),
        // Info items
        _InfoItem(
          icon: Icons.email_outlined,
          label: 'Email',
          value: AppConstants.email,
          isDark: isDark,
        ),
        const SizedBox(height: 16),
        _InfoItem(
          icon: Icons.location_on_outlined,
          label: 'Location',
          value: AppConstants.location,
          isDark: isDark,
        ),
      ],
    )
        .animate()
        .fadeIn(delay: 200.ms, duration: 600.ms)
        .slideX(begin: 0.2, end: 0, duration: 600.ms);
  }
}

class _InfoItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final bool isDark;

  const _InfoItem({
    required this.icon,
    required this.label,
    required this.value,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: AppColors.primaryPurple.withOpacity(0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(
            icon,
            color: AppColors.primaryPurple,
            size: 22,
          ),
        ),
        const SizedBox(width: 16),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: TextStyle(
                fontSize: 13,
                color: isDark
                    ? AppColors.darkTextSecondary
                    : AppColors.lightTextSecondary,
              ),
            ),
            Text(
              value,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: isDark
                    ? AppColors.darkTextPrimary
                    : AppColors.lightTextPrimary,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _StatsRow extends StatelessWidget {
  final bool isDark;
  final bool isMobile;

  const _StatsRow({required this.isDark, required this.isMobile});

  @override
  Widget build(BuildContext context) {
    final stats = [
      {'value': AppConstants.yearsExperience, 'label': 'Years Experience'},
      {'value': AppConstants.projectsCompleted, 'label': 'Projects Completed'},
      {'value': AppConstants.happyClients, 'label': 'Happy Clients'},
      {'value': AppConstants.coffeeCups, 'label': 'Coffee Cups'},
    ];

    if (isMobile) {
      return Wrap(
        spacing: 20,
        runSpacing: 20,
        alignment: WrapAlignment.center,
        children: stats.asMap().entries.map((entry) {
          return _StatCard(
            value: entry.value['value']!,
            label: entry.value['label']!,
            isDark: isDark,
            delay: entry.key * 100,
          );
        }).toList(),
      );
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: stats.asMap().entries.map((entry) {
        return _StatCard(
          value: entry.value['value']!,
          label: entry.value['label']!,
          isDark: isDark,
          delay: entry.key * 100,
        );
      }).toList(),
    );
  }
}

class _StatCard extends StatefulWidget {
  final String value;
  final String label;
  final bool isDark;
  final int delay;

  const _StatCard({
    required this.value,
    required this.label,
    required this.isDark,
    required this.delay,
  });

  @override
  State<_StatCard> createState() => _StatCardState();
}

class _StatCardState extends State<_StatCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 25),
        decoration: BoxDecoration(
          color: _isHovered
              ? (widget.isDark ? AppColors.darkCard : AppColors.lightCard)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: _isHovered
                ? AppColors.primaryPurple.withOpacity(0.5)
                : Colors.transparent,
          ),
        ),
        child: Column(
          children: [
            ShaderMask(
              shaderCallback: (bounds) => AppColors.primaryGradient
                  .createShader(Rect.fromLTWH(0, 0, bounds.width, bounds.height)),
              child: Text(
                widget.value,
                style: const TextStyle(
                  fontSize: 42,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              widget.label,
              style: TextStyle(
                fontSize: 14,
                color: widget.isDark
                    ? AppColors.darkTextSecondary
                    : AppColors.lightTextSecondary,
              ),
            ),
          ],
        ),
      ),
    )
        .animate()
        .fadeIn(delay: Duration(milliseconds: widget.delay), duration: 600.ms)
        .slideY(begin: 0.2, end: 0, duration: 600.ms);
  }
}
