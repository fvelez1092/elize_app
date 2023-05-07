import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SearchWidget extends StatelessWidget {
  const SearchWidget(
      {super.key,
      required this.controller,
      required this.onSearchChanged,
      required this.clearSearch,
      required this.isSearching});

  final TextEditingController controller;
  final Function onSearchChanged;
  final Function clearSearch;
  final RxBool isSearching;

  @override
  Widget build(BuildContext context) {
    final query = ''.obs;
    return SizedBox(
      height: 45,
      child: TextFormField(
        controller: controller,
        onChanged: (value) {
          query.value = value;
          onSearchChanged();
        },
        decoration: InputDecoration(
          hintText: "Buscar",
          hintStyle: const TextStyle(color: Colors.grey, fontSize: 15),
          prefixIcon: const Icon(Icons.search),
          suffixIcon: Obx(
            () => 
                 query.value.isNotEmpty && !isSearching.value
                    ? IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: () {
                          query.value = '';
                          clearSearch();
                        })
                    : const SizedBox(),
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide.none,
          ),
          filled: true,
          // fillColor: LightTheme.colorGrey,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 0, vertical: 0),
        ),
      ),
    );
  }
}
