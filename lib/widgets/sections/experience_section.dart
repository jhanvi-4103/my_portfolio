import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../core/utils/responsive.dart';
import '../common/gradient_text.dart';

class ExperienceSection extends StatelessWidget {
  const ExperienceSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      key: GlobalObjectKey('section_${AppConstants.experienceId}'),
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

              // Timeline
              _Timeline(isDark: isDark),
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
          text: 'Experience',
          style: TextStyle(
            fontSize: Responsive.value(context, mobile: 36, desktop: 48),
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'My professional journey',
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

class _Timeline extends StatelessWidget {
  final bool isDark;

  const _Timeline({required this.isDark});

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);

    return Column(
      children: AppConstants.experience.asMap().entries.map((entry) {
        final index = entry.key;
        final exp = entry.value;
        final isLeft = index % 2 == 0;

        return _TimelineItem(
          role: exp['role'],
          company: exp['company'],
          duration: exp['duration'],
          description: exp['description'],
          isLeft: isLeft,
          isDark: isDark,
          isMobile: isMobile,
          index: index,
          isLast: index == AppConstants.experience.length - 1,
        );
      }).toList(),
    );
  }
}

class _TimelineItem extends StatefulWidget {
  final String role;
  final String company;
  final String duration;
  final String description;
  final bool isLeft;
  final bool isDark;
  final bool isMobile;
  final int index;
  final bool isLast;

  const _TimelineItem({
    required this.role,
    required this.company,
    required this.duration,
    required this.description,
    required this.isLeft,
    required this.isDark,
    required this.isMobile,
    required this.index,
    required this.isLast,
  });

  @override
  State<_TimelineItem> createState() => _TimelineItemState();
}

class _TimelineItemState extends State<_TimelineItem> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final content = MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: widget.isDark ? AppColors.darkCard : AppColors.lightSurface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: _isHovered
                ? AppColors.primaryPurple.withOpacity(0.5)
                : (widget.isDark
                    ? AppColors.darkBorder
                    : AppColors.lightBorder),
            width: _isHovered ? 2 : 1,
          ),
          boxShadow: _isHovered
              ? [
                  BoxShadow(
                    color: AppColors.primaryPurple.withOpacity(0.15),
                    blurRadius: 25,
                    offset: const Offset(0, 10),
                  ),
                ]
              : null,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Duration badge
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                gradient: AppColors.primaryGradient,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                widget.duration,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Role
            Text(
              widget.role,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: widget.isDark
                    ? AppColors.darkTextPrimary
                    : AppColors.lightTextPrimary,
              ),
            ),
            const SizedBox(height: 8),

            // Company
            Row(
              children: [
                Icon(
                  Icons.business_rounded,
                  size: 18,
                  color: AppColors.primaryPurple,
                ),
                const SizedBox(width: 8),
                Text(
                  widget.company,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primaryPurple,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Description
            Text(
              widget.description,
              style: TextStyle(
                fontSize: 15,
                height: 1.6,
                color: widget.isDark
                    ? AppColors.darkTextSecondary
                    : AppColors.lightTextSecondary,
              ),
            ),
          ],
        ),
      ),
    );

    if (widget.isMobile) {
      return Padding(
        padding: const EdgeInsets.only(bottom: 24),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Timeline line and dot
            Column(
              children: [
                Container(
                  width: 16,
                  height: 16,
                  decoration: BoxDecoration(
                    gradient: AppColors.primaryGradient,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primaryPurple.withOpacity(0.4),
                        blurRadius: 8,
                      ),
                    ],
                  ),
                ),
                if (!widget.isLast)
                  Container(
                    width: 2,
                    height: 180,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          AppColors.primaryPurple,
                          AppColors.primaryPurple.withOpacity(0.3),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(width: 20),
            Expanded(child: content),
          ],
        ),
      )
          .animate()
          .fadeIn(
            delay: Duration(milliseconds: widget.index * 200),
            duration: 600.ms,
          )
          .slideY(begin: 0.2, end: 0);
    }

    // Desktop layout with alternating sides
    return Padding(
      padding: const EdgeInsets.only(bottom: 40),
      child: Row(
        children: [
          // Left content or spacer
          Expanded(
            child: widget.isLeft
                ? content
                    .animate()
                    .fadeIn(
                      delay: Duration(milliseconds: widget.index * 200),
                      duration: 600.ms,
                    )
                    .slideX(begin: -0.2, end: 0)
                : const SizedBox(),
          ),

          // Center timeline
          Container(
            width: 60,
            child: Column(
              children: [
                Container(
                  width: 20,
                  height: 20,
                  decoration: BoxDecoration(
                    gradient: AppColors.primaryGradient,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primaryPurple.withOpacity(0.4),
                        blurRadius: 10,
                      ),
                    ],
                  ),
                ),
                if (!widget.isLast)
                  Container(
                    width: 3,
                    height: 160,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          AppColors.primaryPurple,
                          AppColors.primaryPurple.withOpacity(0.2),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
              ],
            ),
          ),

          // Right content or spacer
          Expanded(
            child: widget.isLeft
                ? const SizedBox()
                : content
                    .animate()
                    .fadeIn(
                      delay: Duration(milliseconds: widget.index * 200),
                      duration: 600.ms,
                    )
                    .slideX(begin: 0.2, end: 0),
          ),
        ],
      ),
    );
  }
}
