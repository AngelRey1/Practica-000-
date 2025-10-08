import 'package:flutter/material.dart';

class CustomFloatingActionButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onPressed;
  final bool isEnabled;

  const CustomFloatingActionButton({
    super.key,
    required this.icon,
    this.onPressed,
    this.isEnabled = true,
  });

  @override
  Widget build(BuildContext context) {
    final Color bg = isEnabled
        ? Theme.of(context).colorScheme.primary
        : Colors.grey.shade400;
    return FloatingActionButton(
      onPressed: isEnabled ? onPressed : null,
      backgroundColor: bg,
      child: Icon(icon, color: Colors.white),
    );
  }
}
