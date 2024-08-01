import 'package:flutter/material.dart';
import 'package:majlisapp/constants/constants_export.dart';

class MyMajlisEventCard extends StatefulWidget {
  final String status;
  final String date;
  final String title;
  final String time;
  final String speaker;
  final String language;
  final String name;
  final String gender;
  final VoidCallback onPressed;

  const MyMajlisEventCard({
    super.key,
    required this.status,
    required this.name,
    required this.gender,
    required this.date,
    required this.title,
    required this.time,
    required this.speaker,
    required this.language,
    required this.onPressed,
  });

  @override
  State<MyMajlisEventCard> createState() => _EventCardState();
}

class _EventCardState extends State<MyMajlisEventCard> {
  // Method to get color based on status
  Color _getStatusColor(String status) {
    switch (status) {
      case 'In Review':
        return const Color(0xFFFF8A00);
      case 'Published':
        return const Color(0xFF00CF78);
      case 'Rejected':
        return const Color(0xFFED3737);
      default:
        return MajlisColorTheme().black;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 5),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Container(
                  constraints: BoxConstraints(
                    maxWidth: MediaQuery.of(context).size.width * 0.7,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.status,
                        style: MajlisTextTheme().heading7.copyWith(
                          fontWeight: FontWeight.w700,
                          fontSize: 13,
                          color: _getStatusColor(widget.status), // Set color based on status
                        ),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 2,
                      ),
                      Text(
                        widget.name,
                        style: MajlisTextTheme().heading7.copyWith(
                          fontWeight: FontWeight.w800,
                          color: MajlisColorTheme().black,
                        ),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 2,
                      ),
                    ],
                  ),
                ),
              ),
              const Spacer(),
              Padding(
                padding: const EdgeInsets.only(top: 5),
                child: IconButton(
                  icon: const Icon(Icons.arrow_forward_ios_rounded),
                  onPressed: widget.onPressed,
                ),
              ),
            ],
          ),
          Wrap(
            spacing: 4.0, // Space between items
            runSpacing: 4.0, // Space between lines
            children: [
              Text(widget.time),
              const Text(' | '),
              Text(widget.speaker),
              const Text(' | '),
              Text(widget.language),
              const Text(' | '),
              Text(widget.title),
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
