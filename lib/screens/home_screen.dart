import 'package:flutter/material.dart';

import '../models/enums.dart';
import '../widgets/device_frame.dart';
import 'game_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  GameMode _mode = GameMode.playerVsPlayer;
  AIDifficulty _difficulty = AIDifficulty.easy;

  void _startGame() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => GameScreen(gameMode: _mode, difficulty: _difficulty),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: SafeArea(
        child: DeviceFrame(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 16),
              _Title(),
              const SizedBox(height: 24),
              _ModeToggle(
                selected: _mode,
                onChanged: (m) => setState(() => _mode = m),
              ),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 250),
                child: _mode == GameMode.playerVsAI
                    ? Padding(
                        key: const ValueKey('difficulty'),
                        padding: const EdgeInsets.only(top: 16),
                        child: _DifficultyToggle(
                          selected: _difficulty,
                          onChanged: (d) => setState(() => _difficulty = d),
                        ),
                      )
                    : const SizedBox(key: ValueKey('empty'), height: 16),
              ),
              const SizedBox(height: 24),
              _PlayButton(onTap: _startGame),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}

class _Title extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        Text(
          'TIC',
          style: TextStyle(
            color: Color(0xFFFFCC00),
            fontSize: 32,
            fontWeight: FontWeight.w900,
            letterSpacing: 6,
          ),
        ),
        Text(
          'TAC TOE',
          style: TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.w700,
            letterSpacing: 4,
          ),
        ),
      ],
    );
  }
}

class _ModeToggle extends StatelessWidget {
  final GameMode selected;
  final void Function(GameMode) onChanged;

  const _ModeToggle({required this.selected, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.only(left: 4, bottom: 8),
          child: Text(
            'GAME MODE',
            style: TextStyle(color: Colors.white54, fontSize: 11, letterSpacing: 1.5),
          ),
        ),
        Row(
          children: [
            _ToggleChip(
              label: 'vs Player',
              icon: Icons.people_rounded,
              isSelected: selected == GameMode.playerVsPlayer,
              onTap: () => onChanged(GameMode.playerVsPlayer),
            ),
            const SizedBox(width: 10),
            _ToggleChip(
              label: 'vs AI',
              icon: Icons.smart_toy_rounded,
              isSelected: selected == GameMode.playerVsAI,
              onTap: () => onChanged(GameMode.playerVsAI),
            ),
          ],
        ),
      ],
    );
  }
}

class _DifficultyToggle extends StatelessWidget {
  final AIDifficulty selected;
  final void Function(AIDifficulty) onChanged;

  const _DifficultyToggle({required this.selected, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.only(left: 4, bottom: 8),
          child: Text(
            'DIFFICULTY',
            style: TextStyle(color: Colors.white54, fontSize: 11, letterSpacing: 1.5),
          ),
        ),
        Row(
          children: [
            _ToggleChip(
              label: 'Easy',
              icon: Icons.sentiment_satisfied_rounded,
              isSelected: selected == AIDifficulty.easy,
              onTap: () => onChanged(AIDifficulty.easy),
            ),
            const SizedBox(width: 10),
            _ToggleChip(
              label: 'Hard',
              icon: Icons.whatshot_rounded,
              isSelected: selected == AIDifficulty.hard,
              onTap: () => onChanged(AIDifficulty.hard),
              activeColor: const Color(0xFFE53935),
            ),
          ],
        ),
      ],
    );
  }
}

class _ToggleChip extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;
  final Color activeColor;

  const _ToggleChip({
    required this.label,
    required this.icon,
    required this.isSelected,
    required this.onTap,
    this.activeColor = const Color(0xFFFFCC00),
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? activeColor : Colors.white12,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? activeColor : Colors.white24,
            width: 1.5,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 16, color: isSelected ? Colors.black : Colors.white54),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                color: isSelected ? Colors.black : Colors.white54,
                fontWeight: FontWeight.w700,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PlayButton extends StatelessWidget {
  final VoidCallback onTap;

  const _PlayButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: const Color(0xFFFFCC00),
          borderRadius: BorderRadius.circular(14),
        ),
        child: const Center(
          child: Text(
            'PLAY',
            style: TextStyle(
              color: Colors.black,
              fontSize: 18,
              fontWeight: FontWeight.w900,
              letterSpacing: 3,
            ),
          ),
        ),
      ),
    );
  }
}
