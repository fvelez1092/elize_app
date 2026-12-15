import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SearchWidget extends StatelessWidget {
  const SearchWidget(
      {super.key,
      required this.controller,
      required this.onSearchChanged,
      this.isOffline = false,
      required this.clearSearch,
      required this.isSearching});

  final TextEditingController controller;
  final Function onSearchChanged;
  final Function clearSearch;
  final RxBool isSearching;
  final bool isOffline;

  @override
  Widget build(BuildContext context) {
    Theme.of(context); // Subscribe legacy Get.theme consumers to theme updates.
    return SizedBox(
      height: Get.height < 750 ? 42 : 45,
      child: TextFormField(
        controller: controller,
        onChanged: (value) {
          if (isOffline) {
            isSearching.value = true;
          }
          onSearchChanged();
          if (isOffline) {
            isSearching.value = false;
          }
        },
        decoration: InputDecoration(
          hintText: "Buscar",
          hintStyle: TextStyle(
              color: Colors.grey, fontSize: Get.height < 750 ? 12 : 14),
          prefixIcon: Icon(Icons.search, size: Get.height < 750 ? 18 : 22),
          suffixIcon: Obx(
            () => isSearching.value && controller.text.isNotEmpty
                ? Container(
                    width: 20,
                    height: 20,
                    padding: const EdgeInsets.all(12),
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        Get.theme.colorScheme.primary. withValues(alpha: 0.7),
                      ),
                    ),
                  )
                : !isSearching.value && controller.text.isNotEmpty
                    ? IconButton(
                        icon:
                            Icon(Icons.close, size: Get.height < 750 ? 18 : 22),
                        onPressed: () {
                          if (isOffline) {
                            isSearching.value = true;
                          }
                          clearSearch();
                          if (isOffline) {
                            isSearching.value = false;
                          }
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
