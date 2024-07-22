import 'package:intl/intl.dart';
import 'package:majlisapp/providers/creat_majlis_provider.dart';
import 'package:provider/provider.dart';
import 'package:majlisapp/constants/constants_export.dart';

class FilterBottomSheet extends StatefulWidget {
  const FilterBottomSheet({super.key});

  @override
  _FilterBottomSheetState createState() => _FilterBottomSheetState();
}

class _FilterBottomSheetState extends State<FilterBottomSheet> {
  final TextEditingController _dateController = TextEditingController();
  List<String> selectedTimes = [];
  List<String> selectedDates = [];
  List<String> selectedLanguages = ['Urdu'];
  List<String> selectedGenders = ['Men'];
  String? selectedLocation;
  String? selectedMaulana;

  void _applyFilters() {
    if (_dateController.text.isNotEmpty && selectedDates.contains('Specific Date')) {
      selectedDates.removeWhere((date) => date == 'Specific Date');
      selectedDates.add(_dateController.text);
    }
    final filters = {
      'time': selectedTimes.isEmpty ? '' : selectedTimes.join(',') ,
      'date': selectedDates.isEmpty ? '' : selectedDates.join(','),
      'language': selectedLanguages.isEmpty ? '' : selectedLanguages.join(','),
      'gender': selectedGenders.isEmpty ? '' : selectedGenders.join(','),
      'maulanaName': selectedMaulana ?? '',
    };
    Provider.of<EventProvider>(context, listen: false).applyfilterEvents(filters);
    Navigator.pop(context);
  }

  // String _getTimeFilters() {
  //   List<String> times = [];
  //   if (selectedTimes.contains('Morning')) {
  //     times.add('05:00-11:59');
  //   }
  //   if (selectedTimes.contains('Afternoon')) {
  //     times.add('12:00-15:59');
  //   }
  //   if (selectedTimes.contains('Evening')) {
  //     times.add('16:00-21:59');
  //   }
  //   if (selectedTimes.contains('Night')) {
  //     times.add('22:00-04:59');
  //   }
  //   return times.join(',');
  // }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(25.0),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Filters',
              style: MajlisTextTheme().heading2.copyWith(
                fontWeight: FontWeight.w700,
                color: MajlisColorTheme().darkred,
              ),
            ),
            SizedBoxes.verticalTiny,
            Text(
              'Select one or two tags to filter Majalis.',
              style: MajlisTextTheme().heading6.copyWith(
                fontWeight: FontWeight.w500,
                color: MajlisColorTheme().darkred,
              ),
            ),
            SizedBoxes.vertical15Px,
            InkWell(
              onTap: () {
                setState(() {
                  selectedTimes.clear();
                  selectedDates.clear();
                  selectedLanguages.clear();
                  selectedGenders.clear();
                  _dateController.clear();
                  selectedMaulana = null;
                });
              },
              child: Stack(
                children: [
                  Container(
                    width: 160,
                    height: 40,
                    decoration: BoxDecoration(
                      color: MajlisColorTheme().richerred,
                      shape: BoxShape.rectangle,
                      border: Border.all(
                          color: MajlisColorTheme().richerred, width: 2),
                      borderRadius: const BorderRadius.all(Radius.circular(8)),
                    ),
                    child: Center(
                      child: Text(
                        'Remove Filters',
                        style: MajlisTextTheme().heading7.copyWith(
                          fontWeight: FontWeight.w500,
                          color: MajlisColorTheme().white,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 7,
                    left: 3,
                    child: Icon(
                      Icons.filter_alt_off_rounded,
                      size: 24,
                      color: MajlisColorTheme().white,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            _buildTimeFilter(),
            _buildLanguageFilter(),
            _buildGenderFilter(),
            _buildDateFilter(),
            const SizedBox(height: 20),
            Center(
              child: ElevatedButton(
                onPressed: _applyFilters,
                style: ElevatedButton.styleFrom(
                  backgroundColor: MajlisColorTheme().richerred,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Text(
                  'Apply Filters',
                  style: TextStyle(
                    color: MajlisColorTheme().white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTimeFilter() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Time',
          style: MajlisTextTheme().heading6.copyWith(
            fontWeight: FontWeight.w700,
            color: MajlisColorTheme().darkred,
          ),
        ),
        Wrap(
          spacing: 8.0,
          runSpacing: 4.0,
          children: ['Morning', 'Afternoon', 'Evening', 'Night'].map((option) {
            return Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Checkbox(
                  value: selectedTimes.contains(option),
                  onChanged: (isSelected) {
                    setState(() {
                      if (isSelected!) {
                        selectedTimes.add(option);
                      } else {
                        selectedTimes.remove(option);
                      }
                    });
                  },
                  activeColor: MajlisColorTheme().richerred,
                  checkColor: Colors.white,
                  side: BorderSide(width: 2, color: MajlisColorTheme().darkred),
                ),
                Text(
                  option,
                  style: TextStyle(color: MajlisColorTheme().darkred),
                ),
              ],
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildLanguageFilter() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Languages',
          style: MajlisTextTheme().heading6.copyWith(
            fontWeight: FontWeight.w700,
            color: MajlisColorTheme().darkred,
          ),
        ),
        Wrap(
          spacing: 8.0,
          runSpacing: 4.0,
          children: ['Urdu', 'English', 'Hindi'].map((option) {
            return Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Checkbox(
                  value: selectedLanguages.contains(option),
                  onChanged: (isSelected) {
                    setState(() {
                      if (isSelected!) {
                        selectedLanguages.add(option);
                      } else {
                        selectedLanguages.remove(option);
                      }
                    });
                  },
                  activeColor: MajlisColorTheme().richerred,
                  checkColor: MajlisColorTheme().white,
                  side: BorderSide(width: 2, color: MajlisColorTheme().darkred),
                ),
                Text(
                  option,
                  style: TextStyle(color: MajlisColorTheme().darkred),
                ),
              ],
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildGenderFilter() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Gender',
          style: MajlisTextTheme().heading6.copyWith(
            fontWeight: FontWeight.w700,
            color: MajlisColorTheme().darkred,
          ),
        ),
        Wrap(
          spacing: 8.0,
          runSpacing: 4.0,
          children: ['Men', 'Women', 'Both'].map((option) {
            return Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Checkbox(
                  value: selectedGenders.contains(option),
                  onChanged: (isSelected) {
                    setState(() {
                      if (isSelected!) {
                        selectedGenders.add(option);
                      } else {
                        selectedGenders.remove(option);
                      }
                    });
                  },
                  activeColor: MajlisColorTheme().richerred,
                  checkColor: MajlisColorTheme().white,
                  side: BorderSide(width: 2, color: MajlisColorTheme().darkred),
                ),
                Text(
                  option,
                  style: TextStyle(color: MajlisColorTheme().darkred),
                ),
              ],
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildDateFilter() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Date',
          style: MajlisTextTheme().heading6.copyWith(
            fontWeight: FontWeight.w700,
            color: MajlisColorTheme().darkred,
          ),
        ),
        Wrap(
          spacing: 8.0,
          runSpacing: 4.0,
          children: ['Next Week', 'This Week', 'In 2 Days'].map((option) {
            return Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Checkbox(
                  value: selectedDates.contains(option),
                  onChanged: (isSelected) {
                    setState(() {
                      if (isSelected!) {
                        selectedDates.add(option);
                      } else {
                        selectedDates.remove(option);
                      }
                    });
                  },
                  activeColor: MajlisColorTheme().darkred,
                  checkColor: MajlisColorTheme().white,
                  side: BorderSide(width: 2, color: MajlisColorTheme().darkred),
                ),
                Text(
                  option,
                  style: TextStyle(color: MajlisColorTheme().darkred),
                ),
              ],
            );
          }).toList(),
        ),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Checkbox(
              value: selectedDates.contains('Tomorrow'),
              onChanged: (isSelected) {
                setState(() {
                  if (isSelected!) {
                    selectedDates.add('Tomorrow');
                  } else {
                    selectedDates.remove('Tomorrow');
                  }
                });
              },
              activeColor: MajlisColorTheme().darkred,
              checkColor: MajlisColorTheme().white,
              side: BorderSide(width: 2, color: MajlisColorTheme().darkred),
            ),
            Text(
              'Tomorrow',
              style: TextStyle(color: MajlisColorTheme().darkred),
            ),
            SizedBoxes.horizontal15Px,
            Checkbox(
              value: selectedDates.contains('Specific Date'),
              onChanged: (isSelected) {
                setState(() {
                  if (isSelected!) {
                    selectedDates.add('Specific Date');
                  } else {
                    selectedDates.remove('Specific Date');
                    _dateController.clear();
                  }
                });
              },
              activeColor: MajlisColorTheme().darkred,
              checkColor: Colors.white,
              side: BorderSide(width: 2, color: MajlisColorTheme().richerred),
            ),
            Expanded(
              child: TextFormField(
                controller: _dateController,
                decoration: InputDecoration(
                  fillColor: MajlisColorTheme().darkred,
                  border: OutlineInputBorder(
                    borderSide: BorderSide(color: MajlisColorTheme().darkred),
                  ),
                  labelText: 'Specific Date',
                  labelStyle: TextStyle(color: MajlisColorTheme().darkred),
                  suffixIcon: IconButton(
                    icon: Icon(
                      Icons.calendar_today,
                      color: MajlisColorTheme().darkred,
                    ),
                    onPressed: () async {
                      final DateTime? picked = await showDatePicker(
                        context: context,
                        initialDate: DateTime.now(),
                        firstDate: DateTime(2022),
                        lastDate: DateTime(2030),
                      );
                      if (picked != null) {
                        setState(() {
                          _dateController.text =
                              DateFormat('yyyy-MM-dd').format(picked);
                          if (selectedDates.contains('Specific Date')) {
                            selectedDates.remove('Specific Date');
                            selectedDates.add(_dateController.text);
                          }
                        });
                      }
                    },
                  ),
                ),
              ),
            )
          ],
        ),
      ],
    );
  }
}
