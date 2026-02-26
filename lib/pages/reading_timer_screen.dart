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
  String _note = '';
  final TextEditingController _noteController = TextEditingController();

  void _startTimer() {
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      setState(() {
        _seconds++;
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

  void _showNoteBottomSheet() {
    _noteController.text = _note;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
            left: 20,
            right: 20,
            top: 20,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                "Write Note",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 15),
              TextField(
                controller: _noteController,
                maxLines: 5,
                decoration: InputDecoration(
                  hintText: "Enter your note here...",

                  hintStyle: Theme.of(
                    context,
                  ).textTheme.titleMedium?.copyWith(color: Colors.black54),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              SizedBox(height: 15),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    _note = _noteController.text.trim();
                  });
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF6C5F8D),

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text("Save", style: TextStyle(color: Colors.white)),
              ),
              SizedBox(height: 20),
            ],
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    _noteController.dispose();
    super.dispose();
  }

  String _formatTime(int value) {
    return value.toString().padLeft(2, '0');
  }

  @override
  Widget build(BuildContext context) {
    Color backgroundColor = _isPlaying ? Color(0xFFD3D0E5) : Color(0xFFEDDEE5);

    Color cardColor = _isPlaying ? Color(0xFFD3D0E5) : Color(0xFFEDDEE5);

    return Scaffold(
      backgroundColor: backgroundColor,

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
                SizedBox(height: 8),
                Text(
                  'Reading',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w500,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
            SizedBox(height: 30),
            GestureDetector(
              onTap: _toggleTimer,
              child: Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0xFFD9D9D9),
                  border: BoxBorder.all(color: Color(0xFF9C8DB9), width: 4),
                  boxShadow: [
                    BoxShadow(
                      color: Color(0xFF9A8FB9).withOpacity(0.5),
                      blurRadius: 30,
                      spreadRadius: 10,
                    ),
                  ],
                ),
                child: Icon(
                  _isPlaying ? Icons.pause : Icons.play_arrow,
                  size: 34,
                  color: Colors.white,
                ),
              ),
            ),
            SizedBox(height: 24),
            TextButton.icon(
              onPressed: () {
                print('countdown clicked');
              },
              label: Text(
                'Set countdown',
                style: TextStyle(fontSize: 20, color: Colors.black),
              ),
              icon: Icon(Icons.alarm, color: Colors.grey[700], size: 40),
              style: TextButton.styleFrom(
                backgroundColor: Color(0xFFC3A8CC),
                padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(80),
                ),
              ),
            ),
            Spacer(),
            Container(
              margin: EdgeInsets.all(20),
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: cardColor,
                borderRadius: BorderRadius.circular(20),
                border: BoxBorder.all(color: Colors.black),
              ),
              child: Row(
                children: [
                  Container(
                    width: 90,
                    height: 130,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black26,
                          blurRadius: 4,
                          offset: Offset(2, 2),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadiusGeometry.circular(8),
                      child: Image.asset(
                        widget.book['coverImage'] ?? '',
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.book['title'] ?? 'Unknown Book',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                            color: Colors.black,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        SizedBox(height: 4),
                        Text(
                          widget.book['auther'] ?? 'Unknown auther',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.black,
                            fontWeight: FontWeight.w300,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          widget.book['pages'] ?? 'p.0',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.black,
                            fontWeight: FontWeight.w300,
                          ),
                        ),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          //crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Expanded(
                              child: Text(
                                _note.isEmpty ? 'Notes' : _note,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.black,
                                  decoration: _note.isEmpty
                                      ? TextDecoration.underline
                                      : TextDecoration.none,
                                ),
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: Color(0xFF9992BF),
                                shape: BoxShape.circle,
                              ),
                              child: GestureDetector(
                                onTap: _showNoteBottomSheet,
                                child: Icon(
                                  Icons.note_add,
                                  color: Colors.grey[700],
                                  size: 30,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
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
