import 'package:majlisapp/constants/constants_export.dart';

class UpcomingEventCard extends StatelessWidget {
  final String title;
  final String host;
  final String time;
  final String startsIn;
  final VoidCallback ontap;

  const UpcomingEventCard({
    super.key,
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
            padding: const EdgeInsets.all(16.0),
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
                    Text(
                      title,
                      style: MajlisTextTheme().heading7.copyWith(
                            fontWeight: FontWeight.w600,
                            color: MajlisColorTheme().white,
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
                  'Starts in $startsIn Minutes',
                  style: MajlisTextTheme().headline.copyWith(
                        fontWeight: FontWeight.w600,
                        color: MajlisColorTheme().white,
                      ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
