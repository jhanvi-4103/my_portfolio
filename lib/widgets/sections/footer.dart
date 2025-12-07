import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../core/utils/responsive.dart';

class Footer extends StatelessWidget {
  final ScrollController? scrollController;

  const Footer({super.key, this.scrollController});

  void _scrollToTop() {
    scrollController?.animateTo(
      0,
      duration: const Duration(milliseconds: 800),
      curve: Curves.easeInOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isMobile = Responsive.isMobile(context);
    final currentYear = DateTime.now().year;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: Responsive.value(context, mobile: 24, desktop: 80),
        vertical: 40,
      ),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : AppColors.lightCard,
        border: Border(
          top: BorderSide(
            color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
          ),
        ),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: Responsive.contentMaxWidth(context),
          ),
          child: isMobile
              ? Column(
                  children: [
                    _BackToTopButton(
                      onPressed: _scrollToTop,
                      isDark: isDark,
                    ),
                    const SizedBox(height: 30),
                    _Copyright(currentYear: currentYear, isDark: isDark),
                    const SizedBox(height: 20),
                    _MadeWithLove(isDark: isDark),
                  ],
                )
              : Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _Copyright(currentYear: currentYear, isDark: isDark),
                    _MadeWithLove(isDark: isDark),
                    _BackToTopButton(
                      onPressed: _scrollToTop,
                      isDark: isDark,
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}

class _Copyright extends StatelessWidget {
  final int currentYear;
  final bool isDark;

  const _Copyright({required this.currentYear, required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Text(
      '© $currentYear ${AppConstants.name}. All rights reserved.',
      style: TextStyle(
        fontSize: 14,
        color: isDark
            ? AppColors.darkTextSecondary
            : AppColors.lightTextSecondary,
      ),
    );
  }
}

class _MadeWithLove extends StatelessWidget {
  final bool isDark;

  const _MadeWithLove({required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'Made with ',
          style: TextStyle(
            fontSize: 14,
            color: isDark
                ? AppColors.darkTextSecondary
                : AppColors.lightTextSecondary,
          ),
        ),
        const Icon(
          Icons.favorite,
          color: AppColors.primaryPink,
          size: 18,
        ),
        Text(
          ' using Flutter',
          style: TextStyle(
            fontSize: 14,
            color: isDark
                ? AppColors.darkTextSecondary
                : AppColors.lightTextSecondary,
          ),
        ),
        const SizedBox(width: 8),
        Icon(
          Icons.flutter_dash,
          color: AppColors.primaryBlue,
          size: 20,
        ),
      ],
    );
  }
}

class _BackToTopButton extends StatefulWidget {
  final VoidCallback onPressed;
  final bool isDark;

  const _BackToTopButton({
    required this.onPressed,
    required this.isDark,
  });

  @override
  State<_BackToTopButton> createState() => _BackToTopButtonState();
}

class _BackToTopButtonState extends State<_BackToTopButton> {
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
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          decoration: BoxDecoration(
            gradient: _isHovered ? AppColors.primaryGradient : null,
            color: _isHovered
                ? null
                : (widget.isDark ? AppColors.darkCard : AppColors.lightSurface),
            borderRadius: BorderRadius.circular(30),
            border: _isHovered
                ? null
                : Border.all(
                    color: widget.isDark
                        ? AppColors.darkBorder
                        : AppColors.lightBorder,
                  ),
            boxShadow: _isHovered
                ? [
                    BoxShadow(
                      color: AppColors.primaryPurple.withOpacity(0.3),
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
                Icons.arrow_upward_rounded,
                size: 18,
                color: _isHovered
                    ? Colors.white
                    : (widget.isDark
                        ? AppColors.darkTextSecondary
                        : AppColors.lightTextSecondary),
              ),
              const SizedBox(width: 8),
              Text(
                'Back to top',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: _isHovered
                      ? Colors.white
                      : (widget.isDark
                          ? AppColors.darkTextSecondary
                          : AppColors.lightTextSecondary),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
