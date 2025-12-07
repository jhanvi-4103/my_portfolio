import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../core/constants/app_colors.dart';

class SocialButton extends StatefulWidget {
  final IconData icon;
  final VoidCallback onTap;
  final String? tooltip;

  const SocialButton({
    super.key,
    required this.icon,
    required this.onTap,
    this.tooltip,
  });

  // Factory constructors for common social buttons
  static Widget github({required VoidCallback onTap}) {
    return SocialButton(
      icon: FontAwesomeIcons.github,
      onTap: onTap,
      tooltip: 'GitHub',
    );
  }

  static Widget linkedin({required VoidCallback onTap}) {
    return SocialButton(
      icon: FontAwesomeIcons.linkedin,
      onTap: onTap,
      tooltip: 'LinkedIn',
    );
  }

  static Widget twitter({required VoidCallback onTap}) {
    return SocialButton(
      icon: FontAwesomeIcons.xTwitter,
      onTap: onTap,
      tooltip: 'Twitter',
    );
  }

  static Widget email({required VoidCallback onTap}) {
    return SocialButton(
      icon: Icons.email_outlined,
      onTap: onTap,
      tooltip: 'Email',
    );
  }

  @override
  State<SocialButton> createState() => _SocialButtonState();
}

class _SocialButtonState extends State<SocialButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    Widget button = MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            gradient: _isHovered ? AppColors.primaryGradient : null,
            color: _isHovered
                ? null
                : (isDark ? AppColors.darkCard : AppColors.lightCard),
            borderRadius: BorderRadius.circular(14),
            border: _isHovered
                ? null
                : Border.all(
                    color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
                  ),
            boxShadow: _isHovered
                ? [
                    BoxShadow(
                      color: AppColors.primaryPurple.withOpacity(0.4),
                      blurRadius: 15,
                      offset: const Offset(0, 5),
                    ),
                  ]
                : null,
          ),
          child: Icon(
            widget.icon,
            size: 22,
            color: _isHovered
                ? Colors.white
                : (isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary),
          ),
        ),
      ),
    );

    if (widget.tooltip != null) {
      return Tooltip(
        message: widget.tooltip!,
        child: button,
      );
    }

    return button;
  }
}
