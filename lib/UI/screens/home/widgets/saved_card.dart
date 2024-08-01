import 'package:majlisapp/constants/constants_export.dart';

class SavedEventCard extends StatelessWidget {
  final String title;

  final String host;
  final String time;
  final String startsIn;
  final List<String> tags;
  final VoidCallback ontap;

  const SavedEventCard({
    super.key,
    required this.title,
    required this.host,
    required this.time,
    required this.startsIn,
    required this.tags,
    required this.ontap,
  });

  @override
  Widget build(BuildContext context) {
    print("this is the hello host $host");

    return InkWell(
      onTap: ontap,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'SAVED MAJLIS',
              style: TextStyle(
                color: Colors.black.withOpacity(0.5),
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
                    '$title ',
                    style: TextStyle(
                      color: MajlisColorTheme().richerred,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),
                Row(
                  children: [
                    Icon(Icons.access_time, color: Colors.grey[700], size: 16),
                    SizedBoxes.horizontalMicro,
                    Text(
                      time,
                      style: TextStyle(
                        color: Colors.grey[700],
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            SizedBoxes.verticalMicro,
            Text(
              'Hosted by $host',
              style: MajlisTextTheme().small.copyWith(
                    fontWeight: FontWeight.w600,
                    color: MajlisColorTheme().richerred,
                  ),
            ),
            SizedBoxes.verticalTiny,
            Text(
              startsIn,
              style: TextStyle(
                color: MajlisColorTheme().darkred,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            SizedBoxes.verticalMicro,
            Wrap(
              spacing: 8.0,
              runSpacing: 4.0,
              children: tags.map((tag) {
                return Chip(
                  label: Text(tag),
                  backgroundColor: Colors.grey[200],
                  labelStyle: TextStyle(color: MajlisColorTheme().darkred),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}
