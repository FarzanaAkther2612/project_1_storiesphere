import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class DailyStatisticsCard extends StatefulWidget {
  const DailyStatisticsCard({super.key});

  @override
  State<DailyStatisticsCard> createState() => _DailyStatisticsCardState();
}

class _DailyStatisticsCardState extends State<DailyStatisticsCard> {
  final _supabase = Supabase.instance.client;
  int _todaySeconds = 0;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadTodayTotal();
  }

  Future<void> _loadTodayTotal() async {
    try {
      final userId = _supabase.auth.currentUser?.id;
      if (userId == null) {
        if (!mounted) return;
        setState(() => _isLoading = false);
        return;
      }
      final today = DateTime.now().toIso8601String().split('T')[0];

      final response = await _supabase
          .from('books')
          .select('today_reading_time, last_read_date')
          .eq('user_id', userId);

      int total = 0;
      for (var book in response) {
        if (book['last_read_date'] == today) {
          total += (book['today_reading_time'] ?? 0) as int;
        }
      }

      if (!mounted) return;

      setState(() {
        _todaySeconds = total;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
      });
    }
  }

  String _formatDuration(int seconds) {
    int hours = seconds ~/ 3600;
    int minutes = (seconds % 3600) ~/ 60;
    int secs = seconds % 60;

    if (hours > 0) {
      return '${hours}h ${minutes}m';
    } else if (minutes > 0) {
      return '${minutes}m ${secs}s';
    } else {
      return '${secs}s';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.symmetric(horizontal: 20),
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Color(0xFFF5F5F5),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Daily Statistics',
                style: GoogleFonts.nunitoSans(
                  fontSize: 24,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFFBB96C1),
                ),
              ),
              SizedBox(height: 4),
              if (_isLoading)
                SizedBox(
                  height: 20,
                  width: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Color(0xFFBB96C1),
                  ),
                )
              else if (_todaySeconds == 0)
                Row(
                  children: [
                    Icon(
                      Icons.file_copy_outlined,
                      size: 20,
                      color: Color(0xFFD3D0E5),
                    ),
                    SizedBox(width: 4),
                    Text(
                      'No reading today',
                      style: GoogleFonts.nunitoSans(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFFD3D0E5),
                      ),
                    ),
                  ],
                )
              else
                Row(
                  children: [
                    Icon(Icons.access_time, size: 20, color: Color(0xFF9A8FB9)),
                    SizedBox(width: 4),
                    Text(
                      '${_formatDuration(_todaySeconds)} today',
                      style: GoogleFonts.nunitoSans(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF6C5F8D),
                      ),
                    ),
                  ],
                ),
            ],
          ),
          Positioned(
            right: 16,
            bottom: 16,
            child: CircleAvatar(
              radius: 20,
              backgroundColor: Colors.white,
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Color(0xFFB9A6D3), width: 2),
                ),
                child: Center(
                  child: Text('📖', style: TextStyle(fontSize: 16)),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
