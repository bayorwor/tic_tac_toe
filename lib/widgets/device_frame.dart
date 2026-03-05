import 'package:flutter/material.dart';

class DeviceFrame extends StatelessWidget {
  final Widget child;

  const DeviceFrame({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            _OrangeTab(),
            _YellowShell(child: child),
          ],
        ),
      ),
    );
  }
}

class _OrangeTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 0,
      right: 40,
      child: Container(
        width: 30,
        height: 52,
        decoration: const BoxDecoration(
          color: Color(0xFFFF6600),
          borderRadius: BorderRadius.vertical(
            bottom: Radius.circular(12),
          ),
        ),
      ),
    );
  }
}

class _YellowShell extends StatelessWidget {
  final Widget child;

  const _YellowShell({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFFFCC00),
        borderRadius: BorderRadius.circular(36),
        boxShadow: const [
          BoxShadow(
            color: Color(0x55000000),
            blurRadius: 14,
            offset: Offset(0, 5),
          ),
        ],
      ),
      padding: const EdgeInsets.all(14),
      child: _BlackBoard(child: child),
    );
  }
}

class _BlackBoard extends StatelessWidget {
  final Widget child;

  const _BlackBoard({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(22),
      ),
      padding: const EdgeInsets.all(12),
      child: child,
    );
  }
}
