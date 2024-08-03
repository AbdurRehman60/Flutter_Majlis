// filter_provider.dart
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:flutter/material.dart';

import '../../../../constants/color_theme.dart';
import '../../../../constants/sized_box.dart';
import '../../../../constants/text_theme.dart';
import '../../../../providers/creat_majlis_provider.dart';

class FilterProvider with ChangeNotifier {
  List<String> selectedTimes = [];
  List<String> selectedDates = [];
  List<String> selectedLanguages = [];
  List<String> selectedGenders = [];
  String? selectedLocation;
  String? selectedMaulana;

  void setSelectedTimes(List<String> times) {
    selectedTimes = times;
    notifyListeners();
  }

  void setSelectedDates(List<String> dates) {
    selectedDates = dates;
    notifyListeners();
  }

  void setSelectedLanguages(List<String> languages) {
    selectedLanguages = languages;
    notifyListeners();
  }

  void setSelectedGenders(List<String> genders) {
    selectedGenders = genders;
    notifyListeners();
  }

  void setSelectedLocation(String? location) {
    selectedLocation = location;
    notifyListeners();
  }

  void setSelectedMaulana(String? maulana) {
    selectedMaulana = maulana;
    notifyListeners();
  }

  void clearFilters() {
    selectedTimes.clear();
    selectedDates.clear();
    selectedLanguages.clear();
    selectedGenders.clear();
    selectedLocation = null;
    selectedMaulana = null;
    notifyListeners();
  }
}

class FilterBottomSheet extends StatefulWidget {
  const FilterBottomSheet({super.key});

  @override
  _FilterBottomSheetState createState() => _FilterBottomSheetState();
}

class _FilterBottomSheetState extends State<FilterBottomSheet> {
  final TextEditingController _dateController = TextEditingController();

  @override
  void initState() {
    super.initState();
    final filterProvider = Provider.of<FilterProvider>(context, listen: false);
    if (filterProvider.selectedDates.contains('Specific Date')) {
      _dateController.text = filterProvider.selectedDates.last;
    }
  }

  void _applyFilters() {
    final filterProvider = Provider.of<FilterProvider>(context, listen: false);

    if (_dateController.text.isNotEmpty &&
        filterProvider.selectedDates.contains('Specific Date')) {
      filterProvider.selectedDates
          .removeWhere((date) => date == 'Specific Date');
      filterProvider.selectedDates.add(_dateController.text);
    }

    final filters = <String, String>{};

    // Add selected times
    if (filterProvider.selectedTimes.isNotEmpty) {
      filters['time'] = filterProvider.selectedTimes.join(',');
    }

    // Add selected dates
    if (filterProvider.selectedDates.isNotEmpty) {
      filters['date'] = filterProvider.selectedDates.join(',');
    }

    // Add selected languages
    if (filterProvider.selectedLanguages.isNotEmpty) {
      filters['language'] = filterProvider.selectedLanguages.join(',');
    }

    // Add selected genders
    if (filterProvider.selectedGenders.isNotEmpty) {
      filters['gender'] = filterProvider.selectedGenders.join(',');
    }

    // Add Maulana name
    if (filterProvider.selectedMaulana != null && filterProvider.selectedMaulana!.isNotEmpty) {
      filters['maulanaName'] = filterProvider.selectedMaulana!;
    }

    Provider.of<EventProvider>(context, listen: false).applyfilterEvents(filters);

    Navigator.pop(context);
  }

  void _clearFilters() {
    Provider.of<FilterProvider>(context, listen: false).clearFilters();
    _dateController.clear();
    Provider.of<EventProvider>(context, listen: false).clearFilters();
  }

  @override
  Widget build(BuildContext context) {
    final filterProvider = Provider.of<FilterProvider>(context);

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
              onTap: _clearFilters,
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
                    top: 8,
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
            _buildTimeFilter(filterProvider),
            _buildLanguageFilter(filterProvider),
            _buildGenderFilter(filterProvider),
            _buildDateFilter(filterProvider),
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

  Widget _buildTimeFilter(FilterProvider filterProvider) {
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
                  value: filterProvider.selectedTimes.contains(option),
                  onChanged: (isSelected) {
                    setState(() {
                      if (isSelected!) {
                        filterProvider.selectedTimes.add(option);
                      } else {
                        filterProvider.selectedTimes.remove(option);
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

  Widget _buildLanguageFilter(FilterProvider filterProvider) {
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
                  value: filterProvider.selectedLanguages.contains(option),
                  onChanged: (isSelected) {
                    setState(() {
                      if (isSelected!) {
                        filterProvider.selectedLanguages.add(option);
                      } else {
                        filterProvider.selectedLanguages.remove(option);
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

  Widget _buildGenderFilter(FilterProvider filterProvider) {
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
          children: ['Male', 'Female', 'Both'].map((option) {
            return Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Checkbox(
                  value: filterProvider.selectedGenders.contains(option),
                  onChanged: (isSelected) {
                    setState(() {
                      if (isSelected!) {
                        filterProvider.selectedGenders.add(option);
                      } else {
                        filterProvider.selectedGenders.remove(option);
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

  Widget _buildDateFilter(FilterProvider filterProvider) {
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
                  value: filterProvider.selectedDates.contains(option),
                  onChanged: (isSelected) {
                    setState(() {
                      if (isSelected!) {
                        filterProvider.selectedDates.add(option);
                      } else {
                        filterProvider.selectedDates.remove(option);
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
              value: filterProvider.selectedDates.contains('Tomorrow'),
              onChanged: (isSelected) {
                setState(() {
                  if (isSelected!) {
                    filterProvider.selectedDates.add('Tomorrow');
                  } else {
                    filterProvider.selectedDates.remove('Tomorrow');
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
              value: filterProvider.selectedDates.contains('Specific Date'),
              onChanged: (isSelected) {
                setState(() {
                  if (isSelected!) {
                    filterProvider.selectedDates.add('Specific Date');
                  } else {
                    filterProvider.selectedDates.remove('Specific Date');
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
                          if (filterProvider.selectedDates
                              .contains('Specific Date')) {
                            filterProvider.selectedDates
                                .remove('Specific Date');
                            filterProvider.selectedDates
                                .add(_dateController.text);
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
