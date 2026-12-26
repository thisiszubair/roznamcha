import 'package:material_ui/material_ui.dart';

/// Step 1 of Roznamcha: the welcome screen.
///
/// Read the whole file first. The comments name the idea each part shows.
class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Theme.of(context) walks up the tree to the MaterialApp and gives you
    // its colours and text styles. Never write a colour or a size by hand
    // when the theme already has it.
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Scaffold(
      // SafeArea keeps the content away from the notch and the status bar.
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          // A Column lays its children out top to bottom.
          child: Column(
            children: [
              const Spacer(),
              // A Stack draws its children on top of each other: the circle
              // first, then whatever comes next.
              Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    width: 240,
                    height: 240,
                    decoration: BoxDecoration(
                      color: colors.primaryContainer,
                      shape: BoxShape.circle,
                    ),
                  ),
                  Image.asset(
                    'assets/images/welcome.png',
                    width: 180,
                    height: 180,
                  ),
                ],
              ),
              const SizedBox(height: 32),
              Column(
                children: [
                  Text(
                    'Roznamcha',
                    textAlign: TextAlign.center,
                    style: text.displaySmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: colors.primary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Assalam o Alaikum! Keep a diary of your days.',
                    textAlign: TextAlign.center,
                    style: text.bodyLarge?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  const Expanded(
                    child: FeatureItem(Icons.edit_note, 'Write'),
                  ),
                  const Expanded(child: FeatureItem(Icons.mood, 'Mood')),
                  const Expanded(
                    child: FeatureItem(Icons.lock_outline, 'Private'),
                  ),
                ],
              ),
              const Spacer(),
              Row(
                children: [
                  Expanded(
                    child: FilledButton(
                      onPressed: () {},
                      child: const Text('Get started'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// One small feature: an icon above a label. Composition: the screen is
/// built from three of these, not from three copies of the same code.
class FeatureItem extends StatelessWidget {
  const FeatureItem(this.icon, this.label, {super.key});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Column(
      children: [
        Icon(icon, size: 32, color: colors.primary),
        const SizedBox(height: 4),
        Text(label, style: Theme.of(context).textTheme.labelLarge),
      ],
    );
  }
}
