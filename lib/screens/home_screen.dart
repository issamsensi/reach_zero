import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:reach_zero/logic/counter_service.dart';
import 'package:reach_zero/logic/audio_service.dart';
import 'package:reach_zero/widgets/reach_zero_button.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final CounterService _counterService = CounterService();
  final AudioService _audioService = AudioService();
  
  int _counter = 1000000;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadData(); // _loadData is async but we don't await here in initState
    _audioService.init();
  }

  Future<void> _loadData() async {
    final value = await _counterService.loadCounter();
    if (mounted) {
      setState(() {
        _counter = value;
        _isLoading = false;
      });
    }
  }

  void _decrementCounter() {
    if (_counter > 0) {
      setState(() {
        _counter--;
      });
      _counterService.saveCounter(_counter);
      _audioService.playDropSound();
    }
  }

  @override
  void dispose() {
    _audioService.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          // 1. Background Image
          Image.asset(
            'assets/images/background.jpeg',
            fit: BoxFit.cover,
          ),
          
          // 1b. Dark Overlay for readability
          Container(
            color: Colors.black.withValues(alpha: 0.3),
          ),
          
          // 2. Content
          if (_isLoading)
            const Center(child: CircularProgressIndicator())
          else
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                   // Counter Display - Large Number
                   // Added spacing logic to ensure it's centered but button is below
                   // Actually Column mainAxisAlignment.center does a good job.
                   


                  Text(
                    '$_counter',
                    style: GoogleFonts.outfit(
                      fontSize: 80,
                      fontWeight: FontWeight.w200, // Thinner, more modern look
                      color: Colors.white,
                      letterSpacing: -2.0,
                    ),
                  ),
                  
                  const SizedBox(height: 80), // 80px spacing
                  
                  // Main Button
                  ReachZeroButton(onTap: _decrementCounter),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
