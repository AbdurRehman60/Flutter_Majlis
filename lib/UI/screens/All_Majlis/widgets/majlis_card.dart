import 'package:majlisapp/constants/constants_export.dart';

class EventCard extends StatefulWidget {
  final String date;
  final String title;
  final String time;
  final String speaker;
  final String language;
  final String name;
  final String gender;
  final VoidCallback onPressed;

  const EventCard({
    super.key,
    required this.name,
    required this.gender,
    required this.date,
    required this.title,
    required this.time,
    required this.speaker,
    required this.language,
    required this.onPressed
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
              Expanded(
                child: Container(
                  constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.7),
                  child: Text(
                    widget.name,
                    style: MajlisTextTheme().heading7.copyWith(
                      fontWeight: FontWeight.w800,
                      color: MajlisColorTheme().black,
                    ),
                    overflow: TextOverflow.ellipsis,
                    maxLines: 2,
                  ),
                ),
              ),
              const Spacer(),
              Padding(
                padding: const EdgeInsets.only(top: 5),
                child: IconButton(
                  icon: const Icon(Icons.arrow_forward_ios_rounded),
                  // onPressed: () {
                  //   Navigator.of(context).push(
                  //     MaterialPageRoute(
                  //       builder: (context) {
                  //         return EditMajlis(
                  //           date: widget.date,
                  //           time: widget.time,
                  //           maulanaName: widget.speaker,
                  //           address: widget.title,
                  //           language: widget.language,
                  //           gender: widget.gender,
                  //         );
                  //       },
                  //     ),
                  //   );
                  // },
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