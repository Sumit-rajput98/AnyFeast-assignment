import 'package:flutter/material.dart';

/// Custom page route with subtle slide and fade animation
class SlidePageRoute extends PageRouteBuilder {
  final Widget page;

  SlidePageRoute({required this.page})
    : super(
        pageBuilder: (context, animation, secondaryAnimation) => page,
        transitionDuration: const Duration(milliseconds: 350),
        reverseTransitionDuration: const Duration(milliseconds: 300),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          // Subtle slide from right with fade
          const begin = Offset(0.3, 0.0); // Reduced from 1.0 for subtlety
          const end = Offset.zero;
          const curve = Curves.easeOutCubic;

          var slideTween = Tween(
            begin: begin,
            end: end,
          ).chain(CurveTween(curve: curve));

          var fadeTween = Tween<double>(
            begin: 0.0,
            end: 1.0,
          ).chain(CurveTween(curve: curve));

          return SlideTransition(
            position: animation.drive(slideTween),
            child: FadeTransition(
              opacity: animation.drive(fadeTween),
              child: child,
            ),
          );
        },
      );
}

/// Helper function to navigate with slide animation
void navigateWithSlide(BuildContext context, Widget page) {
  Navigator.push(context, SlidePageRoute(page: page));
}
