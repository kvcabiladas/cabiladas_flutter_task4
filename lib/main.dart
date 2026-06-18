import 'package:flutter/material.dart';

void main() {
  runApp(const AlignmentApp());
}

class AlignmentApp extends StatelessWidget {
  const AlignmentApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'cabiladas_task4',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1976D2),
        ).copyWith(primary: const Color(0xFF9dc183)),
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'cabiladas_task4',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Color(0xff9dc183),
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 20),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          const OptionsScreen(isMainAxisAlignment: true),
                    ),
                  );
                },
                child: const Text(
                  'MainAxisAlignment',
                  style: TextStyle(fontSize: 18, color: Colors.black),
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 20),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          const OptionsScreen(isMainAxisAlignment: false),
                    ),
                  );
                },
                child: const Text(
                  'CrossAxisAlignment',
                  style: TextStyle(fontSize: 18, color: Colors.black),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class OptionsScreen extends StatelessWidget {
  final bool isMainAxisAlignment;

  const OptionsScreen({super.key, required this.isMainAxisAlignment});

  Widget _buildNavButton(
    BuildContext context,
    String label,
    bool isRow,
    MainAxisAlignment mainAxis,
    CrossAxisAlignment crossAxis,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4.0, vertical: 4.0),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: isRow ? Colors.white : Colors.white,
        ),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DisplayScreen(
                title: label,
                isRow: isRow,
                mainAxis: mainAxis,
                crossAxis: crossAxis,
              ),
            ),
          );
        },
        child: Text(label, style: const TextStyle(color: Colors.black)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    String titleText = isMainAxisAlignment
        ? 'MainAxisAlignment'
        : 'CrossAxisAlignment';

    return Scaffold(
      appBar: AppBar(
        title: Text(titleText, style: const TextStyle(color: Colors.white)),
        backgroundColor: Color(0xff9dc183),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- ROW SECTION ---
            Text(
              'ROW',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: isMainAxisAlignment
                  ? [
                      // MainAxisAlignment options (center, spaceAround, spaceBetween, spaceEvenly, start, end)
                      _buildNavButton(
                        context,
                        'MainAxisAlignment.center',
                        true,
                        MainAxisAlignment.center,
                        CrossAxisAlignment.center,
                      ),
                      _buildNavButton(
                        context,
                        'MainAxisAlignment.spaceAround',
                        true,
                        MainAxisAlignment.spaceAround,
                        CrossAxisAlignment.center,
                      ),
                      _buildNavButton(
                        context,
                        'MainAxisAlignment.spaceBetween',
                        true,
                        MainAxisAlignment.spaceBetween,
                        CrossAxisAlignment.center,
                      ),
                      _buildNavButton(
                        context,
                        'MainAxisAlignment.spaceEvenly',
                        true,
                        MainAxisAlignment.spaceEvenly,
                        CrossAxisAlignment.center,
                      ),
                      _buildNavButton(
                        context,
                        'MainAxisAlignment.start',
                        true,
                        MainAxisAlignment.start,
                        CrossAxisAlignment.center,
                      ),
                      _buildNavButton(
                        context,
                        'MainAxisAlignment.end',
                        true,
                        MainAxisAlignment.end,
                        CrossAxisAlignment.center,
                      ),
                    ]
                  : [
                      // CrossAxisAlignment options (start, end, baseline, center, stretch)
                      _buildNavButton(
                        context,
                        'CrossAxisAlignment.start',
                        true,
                        MainAxisAlignment.center,
                        CrossAxisAlignment.start,
                      ),
                      _buildNavButton(
                        context,
                        'CrossAxisAlignment.end',
                        true,
                        MainAxisAlignment.center,
                        CrossAxisAlignment.end,
                      ),
                      _buildNavButton(
                        context,
                        'CrossAxisAlignment.baseline',
                        true,
                        MainAxisAlignment.center,
                        CrossAxisAlignment.baseline,
                      ),
                      _buildNavButton(
                        context,
                        'CrossAxisAlignment.center',
                        true,
                        MainAxisAlignment.center,
                        CrossAxisAlignment.center,
                      ),
                      _buildNavButton(
                        context,
                        'CrossAxisAlignment.stretch',
                        true,
                        MainAxisAlignment.center,
                        CrossAxisAlignment.stretch,
                      ),
                    ],
            ),

            const Divider(height: 40, thickness: 2),

            // --- COLUMN SECTION ---
            Text(
              'COLUMN',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: isMainAxisAlignment
                  ? [
                      // MainAxisAlignment options (center, spaceAround, spaceBetween, spaceEvenly, start, end)
                      _buildNavButton(
                        context,
                        'MainAxisAlignment.center',
                        false,
                        MainAxisAlignment.center,
                        CrossAxisAlignment.center,
                      ),
                      _buildNavButton(
                        context,
                        'MainAxisAlignment.spaceAround',
                        false,
                        MainAxisAlignment.spaceAround,
                        CrossAxisAlignment.center,
                      ),
                      _buildNavButton(
                        context,
                        'MainAxisAlignment.spaceBetween',
                        false,
                        MainAxisAlignment.spaceBetween,
                        CrossAxisAlignment.center,
                      ),
                      _buildNavButton(
                        context,
                        'MainAxisAlignment.spaceEvenly',
                        false,
                        MainAxisAlignment.spaceEvenly,
                        CrossAxisAlignment.center,
                      ),
                      _buildNavButton(
                        context,
                        'MainAxisAlignment.start',
                        false,
                        MainAxisAlignment.start,
                        CrossAxisAlignment.center,
                      ),
                      _buildNavButton(
                        context,
                        'MainAxisAlignment.end',
                        false,
                        MainAxisAlignment.end,
                        CrossAxisAlignment.center,
                      ),
                    ]
                  : [
                      // CrossAxisAlignment options (start, end, baseline, center, stretch)
                      _buildNavButton(
                        context,
                        'CrossAxisAlignment.start',
                        false,
                        MainAxisAlignment.center,
                        CrossAxisAlignment.start,
                      ),
                      _buildNavButton(
                        context,
                        'CrossAxisAlignment.end',
                        false,
                        MainAxisAlignment.center,
                        CrossAxisAlignment.end,
                      ),
                      _buildNavButton(
                        context,
                        'CrossAxisAlignment.baseline',
                        false,
                        MainAxisAlignment.center,
                        CrossAxisAlignment.baseline,
                      ),
                      _buildNavButton(
                        context,
                        'CrossAxisAlignment.center',
                        false,
                        MainAxisAlignment.center,
                        CrossAxisAlignment.center,
                      ),
                      _buildNavButton(
                        context,
                        'CrossAxisAlignment.stretch',
                        false,
                        MainAxisAlignment.center,
                        CrossAxisAlignment.stretch,
                      ),
                    ],
            ),
          ],
        ),
      ),
    );
  }
}

class DisplayScreen extends StatelessWidget {
  final String title;
  final bool isRow;
  final MainAxisAlignment mainAxis;
  final CrossAxisAlignment crossAxis;

  const DisplayScreen({
    super.key,
    required this.title,
    required this.isRow,
    required this.mainAxis,
    required this.crossAxis,
  });

  List<Widget> _buildBoxes() {
    return [
      Container(width: 50, height: 50, color: const Color(0xffee7272)),
      Container(width: 50, height: 50, color: const Color(0xfffff791)),
      Container(width: 50, height: 50, color: const Color(0xff9dcaeb)),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'cabiladas_task4',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Color(0xff9dc183),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      backgroundColor: const Color(0xFFFDF4FF),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 60),
            Text(
              title,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),

            Expanded(
              child: SizedBox(
                width: double.infinity,
                child: isRow
                    ? Row(
                        mainAxisAlignment: mainAxis,
                        crossAxisAlignment: crossAxis,
                        textBaseline: TextBaseline.alphabetic,
                        children: _buildBoxes(),
                      )
                    : Column(
                        mainAxisAlignment: mainAxis,
                        crossAxisAlignment: crossAxis,
                        textBaseline: TextBaseline.alphabetic,
                        children: _buildBoxes(),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
