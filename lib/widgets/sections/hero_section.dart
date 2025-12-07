import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../core/utils/responsive.dart';
import '../common/animated_button.dart';
import '../common/gradient_text.dart';
import '../common/social_button.dart';
import 'package:url_launcher/url_launcher.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  void _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  void _scrollToContact(BuildContext context) {
    final contactContext =
        GlobalObjectKey('section_${AppConstants.contactId}').currentContext;
    if (contactContext != null) {
      Scrollable.ensureVisible(
        contactContext,
        duration: const Duration(milliseconds: 800),
        curve: Curves.easeInOutCubic,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isMobile = Responsive.isMobile(context);
    final screenHeight = Responsive.screenHeight(context);

    return Container(
      key: GlobalObjectKey('section_${AppConstants.heroId}'),
      constraints: BoxConstraints(minHeight: screenHeight),
      child: Stack(
        children: [
          // Animated Background
          _AnimatedBackground(isDark: isDark),

          // Content
          Center(
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: Responsive.value(context, mobile: 24, desktop: 80),
              ),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth: Responsive.contentMaxWidth(context),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment:
                      isMobile ? CrossAxisAlignment.center : CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: screenHeight * 0.15),

                    // Greeting
                    Text(
                      "Hello, I'm",
                      style: TextStyle(
                        fontSize: Responsive.value(context, mobile: 18, desktop: 24),
                        fontWeight: FontWeight.w500,
                        color: isDark
                            ? AppColors.darkTextSecondary
                            : AppColors.lightTextSecondary,
                      ),
                      textAlign: isMobile ? TextAlign.center : TextAlign.left,
                    )
                        .animate()
                        .fadeIn(delay: 200.ms, duration: 600.ms)
                        .slideX(begin: -0.2, end: 0),

                    const SizedBox(height: 16),

                    // Name with Gradient
                    GradientText(
                      text: AppConstants.name,
                      style: TextStyle(
                        fontSize:
                            Responsive.value(context, mobile: 48, desktop: 80),
                        fontWeight: FontWeight.w700,
                        height: 1.1,
                      ),
                    )
                        .animate()
                        .fadeIn(delay: 400.ms, duration: 600.ms)
                        .slideY(begin: 0.3, end: 0),

                    const SizedBox(height: 20),

                    // Animated Roles
                    SizedBox(
                      height: Responsive.value(context, mobile: 40, desktop: 50),
                      child: DefaultTextStyle(
                        style: TextStyle(
                          fontSize:
                              Responsive.value(context, mobile: 20, desktop: 32),
                          fontWeight: FontWeight.w600,
                          color: AppColors.primaryPurple,
                        ),
                        textAlign: isMobile ? TextAlign.center : TextAlign.left,
                        child: AnimatedTextKit(
                          repeatForever: true,
                          animatedTexts: AppConstants.roles.map((role) {
                            return TypewriterAnimatedText(
                              role,
                              speed: const Duration(milliseconds: 100),
                            );
                          }).toList(),
                        ),
                      ),
                    )
                        .animate()
                        .fadeIn(delay: 600.ms, duration: 600.ms),

                    const SizedBox(height: 30),

                    // Subtitle
                    Text(
                      AppConstants.subtitle,
                      style: TextStyle(
                        fontSize:
                            Responsive.value(context, mobile: 16, desktop: 20),
                        height: 1.6,
                        color: isDark
                            ? AppColors.darkTextSecondary
                            : AppColors.lightTextSecondary,
                      ),
                      textAlign: isMobile ? TextAlign.center : TextAlign.left,
                    )
                        .animate()
                        .fadeIn(delay: 800.ms, duration: 600.ms)
                        .slideY(begin: 0.2, end: 0),

                    const SizedBox(height: 40),

                    // CTA Buttons
                    Wrap(
                      alignment:
                          isMobile ? WrapAlignment.center : WrapAlignment.start,
                      spacing: 16,
                      runSpacing: 16,
                      children: [
                        AnimatedButton(
                          text: 'Hire Me',
                          icon: Icons.work_outline,
                          onPressed: () => _scrollToContact(context),
                        ),
                        AnimatedButton(
                          text: 'Download CV',
                          icon: Icons.download_rounded,
                          isPrimary: false,
                          onPressed: () {
                            // TODO: Add resume download
                          },
                        ),
                      ],
                    )
                        .animate()
                        .fadeIn(delay: 1000.ms, duration: 600.ms)
                        .slideY(begin: 0.2, end: 0),

                    const SizedBox(height: 50),

                    // Social Links
                    Row(
                      mainAxisAlignment: isMobile
                          ? MainAxisAlignment.center
                          : MainAxisAlignment.start,
                      children: [
                        SocialButton.github(
                          onTap: () => _launchUrl(AppConstants.github),
                        ),
                        const SizedBox(width: 16),
                        SocialButton.linkedin(
                          onTap: () => _launchUrl(AppConstants.linkedin),
                        ),
                        const SizedBox(width: 16),
                        SocialButton.twitter(
                          onTap: () => _launchUrl(AppConstants.twitter),
                        ),
                        const SizedBox(width: 16),
                        SocialButton.email(
                          onTap: () =>
                              _launchUrl('mailto:${AppConstants.email}'),
                        ),
                      ],
                    )
                        .animate()
                        .fadeIn(delay: 1200.ms, duration: 600.ms)
                        .slideY(begin: 0.2, end: 0),

                    SizedBox(height: screenHeight * 0.1),

                    // Scroll indicator
                    Center(
                      child: Column(
                        children: [
                          Text(
                            'Scroll Down',
                            style: TextStyle(
                              fontSize: 14,
                              color: isDark
                                  ? AppColors.darkTextSecondary
                                  : AppColors.lightTextSecondary,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Icon(
                            Icons.keyboard_arrow_down_rounded,
                            color: AppColors.primaryPurple,
                            size: 30,
                          )
                              .animate(
                                onPlay: (controller) => controller.repeat(),
                              )
                              .slideY(
                                begin: 0,
                                end: 0.3,
                                duration: 800.ms,
                                curve: Curves.easeInOut,
                              )
                              .then()
                              .slideY(
                                begin: 0.3,
                                end: 0,
                                duration: 800.ms,
                                curve: Curves.easeInOut,
                              ),
                        ],
                      ),
                    )
                        .animate()
                        .fadeIn(delay: 1500.ms, duration: 600.ms),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AnimatedBackground extends StatelessWidget {
  final bool isDark;

  const _AnimatedBackground({required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: Stack(
        children: [
          // Gradient Orbs
          Positioned(
            top: -100,
            right: -100,
            child: Container(
              width: 400,
              height: 400,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    AppColors.primaryPurple.withOpacity(isDark ? 0.3 : 0.15),
                    Colors.transparent,
                  ],
                ),
              ),
            )
                .animate(
                  onPlay: (controller) => controller.repeat(reverse: true),
                )
                .scale(
                  begin: const Offset(1, 1),
                  end: const Offset(1.2, 1.2),
                  duration: 4.seconds,
                  curve: Curves.easeInOut,
                ),
          ),
          Positioned(
            bottom: -50,
            left: -100,
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    AppColors.primaryPink.withOpacity(isDark ? 0.25 : 0.12),
                    Colors.transparent,
                  ],
                ),
              ),
            )
                .animate(
                  onPlay: (controller) => controller.repeat(reverse: true),
                )
                .scale(
                  begin: const Offset(1, 1),
                  end: const Offset(1.3, 1.3),
                  duration: 5.seconds,
                  curve: Curves.easeInOut,
                ),
          ),
          Positioned(
            top: 200,
            left: 100,
            child: Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    AppColors.primaryBlue.withOpacity(isDark ? 0.2 : 0.1),
                    Colors.transparent,
                  ],
                ),
              ),
            )
                .animate(
                  onPlay: (controller) => controller.repeat(reverse: true),
                )
                .scale(
                  begin: const Offset(1, 1),
                  end: const Offset(1.4, 1.4),
                  duration: 6.seconds,
                  curve: Curves.easeInOut,
                ),
          ),
        ],
      ),
    );
  }
}
