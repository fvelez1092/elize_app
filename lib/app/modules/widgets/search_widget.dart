import 'package:elize/app/data/global_memory.dart';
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
    return Container(
      height: GlobalMemory.to.height < 750 ? 40 : 50,
      margin: const EdgeInsets.only(bottom: 2,),
      child: TextFormField(
        controller: controller,
        onChanged: (value) {
          onSearchChanged();
        },
        decoration: InputDecoration(
          hintText: "Buscar",
          hintStyle: const TextStyle(color: Colors.grey, fontSize: 15),
          prefixIcon: const Icon(Icons.search),
          suffixIcon: Obx(
            () => 
                 !isSearching.value&&controller.text.isNotEmpty 
                    ? IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: () {
                          // query.value = '';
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
