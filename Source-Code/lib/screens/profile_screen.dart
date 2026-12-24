import 'package:flutter/material.dart';
import '../services/rewards_service.dart';
import 'tournament_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  static const List<String> _avatars = [
    '🦊',
    '🦉',
    '🦁',
    '🐼',
    '🐸',
    '🚀',
    '🌟',
    '🎨',
  ];

  late TextEditingController _nameController;
  late TextEditingController _classController;
  bool _initialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_initialized) {
      final profile = AppStateScope.of(context).profile;
      _nameController = TextEditingController(text: profile.nickname);
      _classController = TextEditingController(text: profile.classroomName);
      _initialized = true;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _classController.dispose();
    super.dispose();
  }

  Future<void> _saveProfile() async {
    final nickname = _nameController.text.trim();
    final classroom = _classController.text.trim();
    await AppStateScope.of(context).updateProfile(
      nickname: nickname.isEmpty ? 'Alex Explorer' : nickname,
      classroomName:
          classroom.isEmpty ? 'Grade 6 - Logic Stars' : classroom,
    );
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Profile saved locally!')),
    );
  }

  Future<void> _confirmReset() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Reset Progress?'),
        content: const Text(
          'This will clear your points, completed puzzles, and earned badges on this device.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Reset'),
          ),
        ],
      ),
    );
    if (confirmed == true && mounted) {
      await AppStateScope.of(context).resetProgress();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Progress reset.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final appState = AppStateScope.of(context);
    final profile = appState.profile;

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Student Profile',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 14),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Choose Your Avatar',
                      style: TextStyle(fontWeight: FontWeight.w800),
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: _avatars.map((emoji) {
                        final selected = profile.avatarEmoji == emoji;
                        return GestureDetector(
                          onTap: () =>
                              appState.updateProfile(avatarEmoji: emoji),
                          child: CircleAvatar(
                            radius: 24,
                            backgroundColor: selected
                                ? Theme.of(context).colorScheme.primary
                                : Theme.of(context)
                                    .colorScheme
                                    .surfaceContainerHighest,
                            child: Text(
                              emoji,
                              style: const TextStyle(fontSize: 24),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      controller: _nameController,
                      decoration: const InputDecoration(
                        labelText: 'Student Nickname',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _classController,
                      decoration: const InputDecoration(
                        labelText: 'Classroom Name',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 12),
                    FilledButton.icon(
                      onPressed: _saveProfile,
                      icon: const Icon(Icons.save_rounded),
                      label: const Text('Save Profile'),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            Card(
              child: SwitchListTile(
                title: const Text(
                  'Dark Mode',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
                subtitle: const Text('Switch between light and dark theme'),
                value: profile.isDarkMode,
                onChanged: (val) => appState.updateProfile(isDarkMode: val),
              ),
            ),
            const SizedBox(height: 12),
            Card(
              child: ListTile(
                leading: const Icon(Icons.emoji_events_rounded),
                title: const Text(
                  'Classroom Tournament',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
                subtitle: const Text('View demo leaderboard & weekly challenges'),
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => const TournamentScreen(),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: _confirmReset,
              icon: const Icon(Icons.delete_outline_rounded),
              label: const Text('Reset Local Progress'),
            ),
          ],
        ),
      ),
    );
  }
}
