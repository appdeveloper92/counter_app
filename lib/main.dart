import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

void main(){
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Smart Counter',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      //home: const CounterPage(),
      debugShowCheckedModeBanner: false,
      home: const SplashScreen(),
    );
  }
}

// --------------------- Splash Screen + Loading Start---------------------
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const CounterPage()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.indigo.shade700,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.calculate_rounded,
              size: 120,
              color: Colors.white,
            ),
            const SizedBox(height: 30),
            const Text(
              'Smart Counter',
              style: TextStyle(
                fontSize: 42,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 50),
            const CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Colors.white70),
              strokeWidth: 6,
            ),
            const SizedBox(height: 20),
            Text(
              'Loading...',
              style: TextStyle(
                fontSize: 20,
                color: Colors.white70,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
// --------------------- Splash Screen + Loading End ---------------------
// --------------------- Main Counter Page Start---------------------
class CounterPage extends StatefulWidget {
  const CounterPage({super.key});

  @override
    State<CounterPage> createState()=> _CounterPageState();

}

class _CounterPageState extends State<CounterPage> {
  int _counter =0;
  bool _isSoundOn = true;
  final FlutterTts _flutterTts=FlutterTts();

  @override
  void initState() {
    super.initState();
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(0.5);
    _flutterTts.setVolume(1.0);
  }
  Future<void> _speakCounter(String text) async {
    if (!_isSoundOn) return;
    await _flutterTts.stop();
    await _flutterTts.speak(text);
  }
  void _incrementCounter(){
    setState(() {
       _counter++;
    });
    _speakCounter('$_counter');
  }
  void _decrementCounter(){
    if(_counter > 0){
      setState(() {
        _counter--;
      });
      _speakCounter('$_counter');
    }else{
      //_speak("zero");
    }
  }
  void _resetCouner(){
    setState(() {
      _counter=0;
    });
    _speakCounter('$_counter');
  }
  void _toggleSound() {
    setState(() {
      _isSoundOn = !_isSoundOn;
    });
    // টগল হলে ফিডব্যাক (যদি সাউন্ড অন থাকে)
    if (_isSoundOn) {
      _speakCounter('Sound enabled');
      CustomSnackBar.show(
        context: context,
        message: "Sound enabled",
        icon: Icons.volume_up,
        color: Colors.green,
      );
    } else {
      CustomSnackBar.show(
        context: context,
        message: "Sound muted",
        icon: Icons.volume_off,
        color: Colors.redAccent,
      );
    }
  }

  Widget _soundToggleButton() {
    final Color color =
    _isSoundOn ? Colors.teal : Colors.redAccent;
    final IconData icon =
    _isSoundOn ? Icons.volume_up : Icons.volume_off;

    return GestureDetector(
      onTap: _toggleSound,
      child: Container(
        width: 75,
        height: 75,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: color.withOpacity(0.12),
          border: Border.all(color: color, width: 3.5),
        ),
        child: Icon(
          icon,
          size: 40,
          color: color,
        ),
      ),
    );
  }
  @override
  void dispose() {
    _flutterTts.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,  // ← এটা যোগ করো (সবচেয়ে গুরুত্বপূর্ণ)

      appBar: AppBar(
        title: const Text(
            "Smart Counter",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 26,
            letterSpacing: 0.8,
          ),
        ),
        centerTitle: true,
        elevation: 0,
        scrolledUnderElevation: 6,
        shadowColor: Colors.black26,
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.indigo.shade800,
                Colors.indigo.shade500,
              ],
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.15),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
        ),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(28)),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            onPressed: () {
              // তোমার অ্যাকশন
            },
          ),
        ],
      ),

      body: SafeArea(  // ← body-কে SafeArea-এ রাখো
        top: true,     // স্ট্যাটাস বার এড়িয়ে যাবে
        bottom: true,
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Colors.indigo.shade50, Colors.white],
            ),
          ),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Count",
                  style: TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey[900],
                    letterSpacing: 1.2,
                    shadows: [
                      Shadow(
                        blurRadius: 8,
                        color: Colors.black26,
                        offset: Offset(2, 4),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // Animated counter display
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 400),
                  transitionBuilder: (child, animation) => ScaleTransition(
                    scale: animation,
                    child: child,
                  ),
                  child: Text(
                    '$_counter',
                    key: ValueKey<int>(_counter),
                    style: TextStyle(
                      fontSize: 140,
                      fontWeight: FontWeight.bold,
                      color: _counter == 0 ? Colors.redAccent : Colors.indigo,
                    ),
                  ),
                ),

                const SizedBox(height: 100),

                // Buttons row
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _actionButton(
                      icon: Icons.remove,
                      color: Colors.orange,
                      onTap: _decrementCounter,
                    ),
                    const SizedBox(width: 50),
                    _actionButton(
                      icon: Icons.refresh,
                      color: Colors.grey.shade700,
                      size: 90,
                      onTap: _resetCouner,
                    ),
                    const SizedBox(width: 50),
                    _actionButton(
                      icon: Icons.add,
                      color: Colors.green,
                      onTap: _incrementCounter,
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _soundToggleButton()
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  _counter == 0 ? "Minimum reached" : "Tap buttons to change",
                  style: TextStyle(
                    fontSize: 20,
                    color: Colors.grey[600],
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

Widget _actionButton({
  required IconData icon,
  required Color color,
  required VoidCallback onTap,
  double size = 75,
}) {
  return GestureDetector(
    onTap: onTap,
    child: Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color.withOpacity(0.12),
        border: Border.all(color: color, width: 3.5),
      ),
      child: Icon(
        icon,
        size: size * 0.55,
        color: color,
      ),
    ),
  );
}
class CustomSnackBar {
  static void show({
    required BuildContext context,
    required String message,
    required IconData icon,
    required Color color,
  }) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: color,
        elevation: 10,
        margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        duration: const Duration(seconds: 2),
        content: Row(
          children: [
            Icon(icon, color: Colors.white),
            const SizedBox(width: 12),
            Text(
              message,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}



