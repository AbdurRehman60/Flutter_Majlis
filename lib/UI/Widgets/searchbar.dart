import 'package:flutter/material.dart';
import 'package:majlisapp/constants/color_theme.dart';

class CustomSearchBar extends StatefulWidget {
  const CustomSearchBar({super.key, required this.onChanged});
  final ValueChanged<String> onChanged;

  @override
  State<CustomSearchBar> createState() => _CustomSearchBarState();
}

class _CustomSearchBarState extends State<CustomSearchBar> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 230,
      height: 53,
      child: TextField(
        controller: _searchController,
        onChanged: widget.onChanged,
        decoration: InputDecoration(
          hintText: 'Type Majlis Name or Maulana',
          hintStyle: TextStyle(fontSize: 12, color: MajlisColorTheme().darkred),
          prefixIcon: Icon(
            Icons.search,
            color: MajlisColorTheme().darkred,
          ),
          border: const OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(10.0)),
              borderSide: BorderSide.none),
          fillColor: Colors.white,
          filled: true,
        ),
      ),
    );
  }
}
