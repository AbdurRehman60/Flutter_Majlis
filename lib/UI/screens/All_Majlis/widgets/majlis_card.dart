import 'package:majlisapp/UI/screens/All_Majlis/widgets/majlis_view_screen.dart';
import 'package:majlisapp/constants/constants_export.dart';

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
                style: MajlisTextTheme().heading7.copyWith(
                  fontWeight: FontWeight.w800,
                  color: MajlisColorTheme().black,
                ),
              ),
              const Spacer(),
              Padding(
                padding: const EdgeInsets.only(top: 5),
                child: IconButton(
                  icon: const Icon(Icons.arrow_forward_ios_sharp),
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) {
                          return MajlisViewScreen(date: widget.time);
                        },
                      ),
                    );
                  },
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
