import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

final subtitles =
    'Dear Diary, I have given you all of my secrets and still you demand more of me. So here is my heart in the form of a story.'
        .split(' ');

class _MainAppState extends State<MainApp> {
  late final FixedExtentScrollController _scrollController;

  @override
  void initState() {
    _scrollController = FixedExtentScrollController();
    super.initState();
  }

  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Center(
          child: Column(
            spacing: 30,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                height: 40,
                child: TimelineWidget(
                  currentIndex: _currentIndex,
                  scrollController: _scrollController,
                ),
              ),
              ElevatedButton(
                onPressed: () async {
                  setState(() {
                    _currentIndex =
                        _currentIndex < (subtitles.length - 1)
                            ? _currentIndex + 1
                            : 0;
                  });
                  await _scrollController.animateToItem(
                    _currentIndex,
                    duration: const Duration(milliseconds: 200),
                    curve: Curves.elasticIn,
                  );
                },
                child: Text('Next'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class TimelineWidget extends StatelessWidget {
  const TimelineWidget({
    required this.currentIndex,
    required this.scrollController,
    super.key,
  });

  final int currentIndex;
  final ScrollController scrollController;

  @override
  Widget build(BuildContext context) {
    return RotatedBox(
      quarterTurns: -1,
      child: ListWheelScrollView(
        controller: scrollController,
        clipBehavior: Clip.none,
        itemExtent: 80,
        children: List.generate(subtitles.length, (index) {
          final subtitle = subtitles[index];

          return RotatedBox(
            quarterTurns: 1,
            child: ChoiceChip(
              selected: index == currentIndex,
              showCheckmark: false,
              onSelected: (_) => {},
              label: Text(
                subtitle,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(height: 1),
              ),
              shape: const StadiumBorder(),
            ),
          );
        }),
      ),
    );
  }
}
