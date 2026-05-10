import 'package:flutter/material.dart';
import '../utils/app_theme.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  final List<Offset> _markers = [];

  @override
  Widget build(BuildContext context) {
    final preset = const [
      _Place('Library', Icons.local_library, Offset(0.25, 0.30)),
      _Place('Cafeteria', Icons.local_cafe, Offset(0.70, 0.25)),
      _Place('Hostel', Icons.apartment, Offset(0.20, 0.70)),
      _Place('Auditorium', Icons.theater_comedy, Offset(0.65, 0.65)),
      _Place('Sports', Icons.sports_soccer, Offset(0.85, 0.50)),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Campus Map'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'Clear markers',
            onPressed: () => setState(() => _markers.clear()),
          ),
        ],
      ),
      body: LayoutBuilder(builder: (context, constraints) {
        return GestureDetector(
          onTapDown: (d) {
            setState(() {
              _markers.add(Offset(
                d.localPosition.dx / constraints.maxWidth,
                d.localPosition.dy / constraints.maxHeight,
              ));
            });
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                  duration: Duration(seconds: 1),
                  content: Text('📍 Marker added')),
            );
          },
          child: Stack(
            children: [
              // Map background (placeholder pattern)
              Container(
                width: double.infinity,
                height: double.infinity,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.green.shade100,
                      Colors.lightBlue.shade100,
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: CustomPaint(
                  painter: _GridPainter(),
                ),
              ),
              const Positioned(
                top: 16,
                left: 16,
                right: 16,
                child: Card(
                  child: Padding(
                    padding: EdgeInsets.all(12),
                    child: Row(
                      children: [
                        Icon(Icons.touch_app, color: AppTheme.primary),
                        SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'Tap anywhere on the map to drop a marker',
                            style: TextStyle(fontWeight: FontWeight.w500),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              // Preset places
              ...preset.map((p) => Positioned(
                    left: p.pos.dx * constraints.maxWidth - 24,
                    top: p.pos.dy * constraints.maxHeight - 24,
                    child: Column(
                      children: [
                        CircleAvatar(
                          backgroundColor: AppTheme.primary,
                          child: Icon(p.icon, color: Colors.white, size: 20),
                        ),
                        Container(
                          margin: const EdgeInsets.only(top: 4),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(p.name,
                              style: const TextStyle(
                                  fontSize: 11, fontWeight: FontWeight.w600)),
                        ),
                      ],
                    ),
                  )),
              // User dropped markers
              ..._markers.map((m) => Positioned(
                    left: m.dx * constraints.maxWidth - 16,
                    top: m.dy * constraints.maxHeight - 32,
                    child: const Icon(Icons.location_on,
                        size: 36, color: Colors.red),
                  )),
            ],
          ),
        );
      }),
    );
  }
}

class _Place {
  final String name;
  final IconData icon;
  final Offset pos;
  const _Place(this.name, this.icon, this.pos);
}

class _GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.4)
      ..strokeWidth = 1;
    const step = 40.0;
    for (double x = 0; x < size.width; x += step) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = 0; y < size.height; y += step) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
