import 'package:flutter/material.dart';

// -----------------------------------------------------------------------
// PitchHub - Header Branding Previewer
//
// REAL-WORLD USE CASE:
// PitchHub is a mobile app connecting student founders with mentors and
// investors. Every screen in the app uses an AppBar as its header. Before
// shipping a new screen, a developer or designer often wants to preview
// different header styles (color, title alignment, elevation/shadow)
// WITHOUT rebuilding the app each time.
//
// This tiny demo simulates that workflow: it puts the AppBar widget on
// screen and gives the presenter live controls to change three of its
// properties, so the class can see each property's effect instantly.
// -----------------------------------------------------------------------

void main() {
  runApp(const PitchHubDemo());
}

class PitchHubDemo extends StatelessWidget {
  const PitchHubDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PitchHub Header Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.indigo),
      home: const HeaderPreviewScreen(),
    );
  }
}

class HeaderPreviewScreen extends StatefulWidget {
  const HeaderPreviewScreen({super.key});

  @override
  State<HeaderPreviewScreen> createState() => _HeaderPreviewScreenState();
}

class _HeaderPreviewScreenState extends State<HeaderPreviewScreen> {
  // ---- State that drives the three AppBar properties we're demoing ----

  // Property 1: backgroundColor -> controls the fill color of the header.
  Color _backgroundColor = Colors.indigo;

  // Property 2: centerTitle -> controls whether the title text is
  // centered or left-aligned next to the leading icon.
  bool _centerTitle = false;

  // Property 3: elevation -> controls the shadow depth cast under the
  // AppBar, which visually separates it from the body content.
  double _elevation = 4.0;

  // A few preset colors so the live demo is a quick tap, not a full
  // color picker (keeps the in-class demo fast and smooth).
  final List<Color> _colorOptions = const [
    Colors.indigo,
    Colors.teal,
    Colors.deepOrange,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // -----------------------------------------------------------------
      // THIS is the widget being demonstrated: AppBar.
      // Its three properties below are wired to the state above, so
      // tapping the controls further down the screen changes it live.
      // -----------------------------------------------------------------
      appBar: AppBar(
        title: const Text('PitchHub'),
        backgroundColor: _backgroundColor, // Property 1
        centerTitle: _centerTitle, // Property 2
        elevation: _elevation, // Property 3
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Header Branding Previewer',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            const Text(
              'Use the controls below to change the AppBar live.',
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 24),

            // --- Control for Property 1: backgroundColor ---
            const Text('1. backgroundColor',
                style: TextStyle(fontWeight: FontWeight.w600)),
            const Text(
              'Default: Colors.indigo. Changes the fill color of the '
                  'header bar. A developer adjusts this to match app/brand '
                  'colors or to signal different app sections.',
            ),
            const SizedBox(height: 8),
            Row(
              children: _colorOptions.map((color) {
                final bool isSelected = color == _backgroundColor;
                return Padding(
                  padding: const EdgeInsets.only(right: 10),
                  child: GestureDetector(
                    onTap: () => setState(() => _backgroundColor = color),
                    child: CircleAvatar(
                      backgroundColor: color,
                      radius: isSelected ? 18 : 14,
                      child: isSelected
                          ? const Icon(Icons.check, color: Colors.white, size: 16)
                          : null,
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 24),

            // --- Control for Property 2: centerTitle ---
            const Text('2. centerTitle',
                style: TextStyle(fontWeight: FontWeight.w600)),
            const Text(
              'Default: false. Toggles whether the title text sits '
                  'centered in the header or left-aligned. Centered titles '
                  'read as more "branded/formal"; left-aligned reads as more '
                  '"functional/utility" (common in Android-style apps).',
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Center the title'),
              value: _centerTitle,
              onChanged: (value) => setState(() => _centerTitle = value),
            ),
            const SizedBox(height: 12),

            // --- Control for Property 3: elevation ---
            const Text('3. elevation',
                style: TextStyle(fontWeight: FontWeight.w600)),
            const Text(
              'Default: 4.0. Controls the shadow depth beneath the '
                  'header. A developer lowers this to 0 for a flat, modern '
                  'look, or raises it to make the header visually "float" '
                  'above scrolling content.',
            ),
            Slider(
              value: _elevation,
              min: 0,
              max: 16,
              divisions: 8,
              label: _elevation.toStringAsFixed(0),
              onChanged: (value) => setState(() => _elevation = value),
            ),
          ],
        ),
      ),
    );
  }
}