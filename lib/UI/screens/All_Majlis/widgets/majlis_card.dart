import 'package:flutter/material.dart';
import 'package:majlisapp/constants/color_theme.dart';
import 'package:majlisapp/constants/sized_box.dart';
import 'package:majlisapp/constants/text_theme.dart';

class EventCard extends StatefulWidget {
  final String title;
  final String time;
  final String speaker;
  final String language;

  const EventCard({
    super.key,
    required this.title,
    required this.time,
    required this.speaker,
    required this.language,
  });
  @override
  State<EventCard> createState() => _EventCardState();
}

class _EventCardState extends State<EventCard> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 5),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                widget.title,
                style: MajlisTextTheme().heading6.copyWith(
                      fontWeight: FontWeight.w800,
                      color: MajlisColorTheme().black,
                    ),
              ),
              SizedBoxes.horizontalGargangua,
              Padding(
                padding: const EdgeInsets.only(top: 5),
                child: IconButton(
                  icon: const Icon(Icons.arrow_forward_ios_sharp),
                  onPressed: () {}, // Add your toggle logic here
                ),
              ),
            ],
          ),
          Row(
            children: [
              Text(widget.time),
              const Text(' | '),
              Text(widget.speaker),
              const Text(' | '),
              Text(widget.language),
            ],
          ),
          const Divider(
            color: Color.fromARGB(255, 90, 89, 89),
          )
        ],
      ),
    );
  }
}
