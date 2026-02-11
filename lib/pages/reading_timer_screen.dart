import 'package:flutter/material.dart';
import 'dart:async';

class ReadingTimerScreen extends StatefulWidget {
  final Map<String, dynamic> book;

  const ReadingTimerScreen({Key? key, required this.book}) : super(key: key);

  @override
  State<ReadingTimerScreen> createState() => _ReadingTimerScreenState();
}

class _ReadingTimerScreenState extends State<ReadingTimerScreen> {
  Timer? _timer;
  int _seconds = 0;
  int _minutes = 0;
  bool _isPlaying = false;

  void _startTimer() {
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      setState(() {
        if (_seconds == 60) {
          _seconds = 0;
          _minutes++;
        }
      });
    });
  }

  void _pauseTimer() {
    _timer?.cancel();
  }

  void _toggleTimer() {
    setState(() {
      _isPlaying = !_isPlaying;
    });
    if (_isPlaying) {
      _startTimer();
    } else {
      _pauseTimer();
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String _formatTime(int value) {
    return value.toString().padLeft(2, '0');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFD3D0E5),
      body: SafeArea(
        child: Column(
          children: [
            Padding(padding: EdgeInsetsGeometry.symmetric(vertical: 20)),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  width: 80,
                  height: 70,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(0),
                      topRight: Radius.circular(40),
                      bottomRight: Radius.circular(40),
                      bottomLeft: Radius.circular(0),
                    ),
                    color: Color(0xFF9992BF),
                  ),
                  child: IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: Icon(
                      Icons.arrow_back,
                      color: Color(0xFFD3D0E5),
                      size: 40,
                    ),
                  ),
                ),
                ElevatedButton.icon(
                  onPressed: () => Navigator.pop(context),
                  label: Text('Done', style: TextStyle(fontSize: 24)),
                  icon: Icon(Icons.check_circle, size: 40),
                  style: ElevatedButton.styleFrom(
                    minimumSize: Size(130, 70),
                    backgroundColor: Color(0xFF9992BF),
                    foregroundColor: Color(0xFFD3D0E5),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.only(
                        topLeft: Radius.circular(40),
                        bottomLeft: Radius.circular(40),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Spacer(),
            Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,

                  children: [
                    _TimeDigit(_formatTime(_minutes)[0]),
                    _TimeDigit(_formatTime(_minutes)[1]),
                    _TimeSeparator(),
                    _TimeDigit(_formatTime(_seconds)[0]),
                    _TimeDigit(_formatTime(_seconds)[1]),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _TimeDigit extends StatelessWidget {
  final String digit;

  const _TimeDigit(this.digit);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Stack(
        alignment: AlignmentGeometry.center,
        children: [
          Text(
            digit,
            style: TextStyle(fontSize: 100, color: Color(0xFFC3A8CC)),
          ),
          Text(
            digit,
            style: TextStyle(
              fontSize: 100,

              foreground: Paint()
                ..style = PaintingStyle.stroke
                ..strokeWidth = 1
                ..color = Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}

class _TimeSeparator extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.symmetric(horizontal: 8),
      child: Stack(
        children: [
          Text(":", style: TextStyle(fontSize: 100, color: Color(0xFFC3A8CC))),
          Text(
            ":",
            style: TextStyle(
              fontSize: 100,

              foreground: Paint()
                ..style = PaintingStyle.stroke
                ..strokeWidth = 1
                ..color = Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}
