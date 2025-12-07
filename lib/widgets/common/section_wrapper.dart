import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:visibility_detector/visibility_detector.dart';

class SectionWrapper extends StatefulWidget {
  final String sectionId;
  final Widget child;
  final Color? backgroundColor;
  final EdgeInsetsGeometry? padding;

  const SectionWrapper({
    super.key,
    required this.sectionId,
    required this.child,
    this.backgroundColor,
    this.padding,
  });

  @override
  State<SectionWrapper> createState() => _SectionWrapperState();
}

class _SectionWrapperState extends State<SectionWrapper> {
  bool _isVisible = false;

  @override
  Widget build(BuildContext context) {
    return VisibilityDetector(
      key: Key(widget.sectionId),
      onVisibilityChanged: (info) {
        if (info.visibleFraction > 0.1 && !_isVisible) {
          setState(() => _isVisible = true);
        }
      },
      child: Container(
        key: Key('section_${widget.sectionId}'),
        color: widget.backgroundColor,
        padding: widget.padding,
        child: _isVisible
            ? widget.child
                .animate()
                .fadeIn(duration: 600.ms, curve: Curves.easeOut)
                .slideY(begin: 0.1, end: 0, duration: 600.ms, curve: Curves.easeOut)
            : Opacity(opacity: 0, child: widget.child),
      ),
    );
  }
}
