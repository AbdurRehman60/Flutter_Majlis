import 'package:majlisapp/constants/constants_export.dart';

class UpcomingEventCard extends StatelessWidget {
  final String title;
  final String host;
  final String time;
  final String startsIn;
  // final List<String> tags;
  final VoidCallback ontap;

  const UpcomingEventCard({
    super.key,
    // required this.tags,

    required this.ontap,
    required this.title,
    required this.host,
    required this.time,
    required this.startsIn,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: ontap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Container(
          color: MajlisColorTheme().darkred,
          child: Padding(
            padding: const EdgeInsets.only(top: 16, left: 16, right: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'UPCOMING',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.6),
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: Text(
                        title,
                        style: MajlisTextTheme().heading7.copyWith(
                              fontWeight: FontWeight.w600,
                              color: MajlisColorTheme().white,
                            ),
                      ),
                    ),
                    Row(
                      children: [
                        Icon(Icons.access_time,
                            color: MajlisColorTheme().white, size: 16),
                        const SizedBox(width: 4),
                        Text(
                          time,
                          style: MajlisTextTheme().headline.copyWith(
                                fontWeight: FontWeight.w400,
                                color: MajlisColorTheme().white,
                              ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  'Hosted by $host',
                  style: MajlisTextTheme().small.copyWith(
                        fontWeight: FontWeight.w400,
                        color: MajlisColorTheme().white,
                      ),
                ),
                const SizedBox(height: 8),
                Text(
                   startsIn,
                  style: MajlisTextTheme().headline.copyWith(
                        fontWeight: FontWeight.w600,
                        color: MajlisColorTheme().white,
                      ),
                ),
                SizedBoxes.verticalMicro,

                const Divider()
                // Wrap(
                //   spacing: 8.0,
                //   runSpacing: 4.0,
                //   children: tags.map((tag) {
                //     return Chip(
                //       label: Text(tag),
                //       backgroundColor: Colors.grey[200],
                //       labelStyle: TextStyle(color: MajlisColorTheme().darkred),
                //     );
                //   }).toList(),
                // ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
