import 'package:flutter/material.dart';

void main() => runApp(const SeasonsApp());

class SeasonsApp extends StatelessWidget {
  const SeasonsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          title: const Text(
            'SEASONS',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
          backgroundColor: Colors.white,
          elevation: 0,
          centerTitle: true,
        ),
        body: const Padding(
          padding: EdgeInsets.all(16.0),
          child: SeasonRow(),
        ),
      ),
    );
  }
}

// Row with two country containers
class SeasonRow extends StatefulWidget {
  const SeasonRow({super.key});

  @override
  State<SeasonRow> createState() => _SeasonRowState();
}

class _SeasonRowState extends State<SeasonRow> {
  // Current season index for each country
  int _franceSeason = 0;
  int _cambodiaSeason = 0;

  final List<String> franceImages = [
    'assets/france_spring.png',
    'assets/france_summer.png',
    'assets/france_fall.png',
    'assets/france_winter.png',
  ];

  final List<String> cambodiaImages = [
    'assets/cambodia_dry.png',
    'assets/cambodia_wet.png',
  ];

  void _nextFranceSeason() {
    setState(() {
      _franceSeason = (_franceSeason + 1) % franceImages.length;
    });
  }

  void _nextCambodiaSeason() {
    setState(() {
      _cambodiaSeason = (_cambodiaSeason + 1) % cambodiaImages.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 300,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Row(
        children: [
          // France Container
          Expanded(
            child: GestureDetector(
              onTap: _nextFranceSeason,
              child: Column(
                children: [
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.asset(
                        franceImages[_franceSeason],
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'FRANCE',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 12),

          // Cambodia Container
          Expanded(
            child: GestureDetector(
              onTap: _nextCambodiaSeason,
              child: Column(
                children: [
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.asset(
                        cambodiaImages[_cambodiaSeason],
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'CAMBODIA',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
