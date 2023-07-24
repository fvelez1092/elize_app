import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/activitie_response_model.dart';
import 'package:elize/app/modules/class-activities/widgets/card_task_widget.dart';
import 'package:elize/app/modules/widgets/dont_data_widget.dart';
import 'package:elize/app/modules/widgets/search_widget.dart';
import 'package:elize/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ColumnTabSectionWidget extends StatelessWidget {
  const ColumnTabSectionWidget({
    super.key,
    required this.list,
    required this.isLoading,
    required this.onRefresh,
    required this.onSearchChanged,
    required this.clearSearch,
    required this.searchcontroller,
    required this.scrollController,
    required this.urlSvgDontData,
    required this.titledontData,
    required this.subtitleDontData,
  });
  final List<Activitie> list;
  final RxBool isLoading;
  final Function({bool isFirst}) onRefresh;
  final VoidCallback onSearchChanged;
  final VoidCallback clearSearch;
  final TextEditingController searchcontroller;
  final ScrollController scrollController;
  final String urlSvgDontData;
  final String titledontData;
  final String subtitleDontData;

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async {
        await onRefresh(isFirst: true);
      },
      child: Column(
        children: [
          // Otros elementos arriba
          SizedBox(
            height: GlobalMemory.to.height < 750 ? 7 : 10,
          ),
          SearchWidget(
            controller: searchcontroller,
            onSearchChanged: onSearchChanged,
            clearSearch: clearSearch,
            isSearching: isLoading,
          ),
          SizedBox(
            height: GlobalMemory.to.height < 750 ? 7 : 10,
          ), // Espacio para elementos superiores

          Expanded(
            child: list.isEmpty
                ? SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    child: DontDataWidget(
                      svgDir: urlSvgDontData,
                      textTitle: titledontData,
                      textSubtitle: subtitleDontData,
                      height: GlobalMemory.to.height < 750 ? 70 : 80,
                      width: GlobalMemory.to.height < 750 ? 70 : 80,
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(0),
                    controller: scrollController,
                    // shrinkWrap: true,
                    physics: const AlwaysScrollableScrollPhysics(),
                    itemCount: isLoading.value && list.isNotEmpty
                        ? list.length + 1
                        : list.length,
                    itemBuilder: (context, index) {
                      if (isLoading.value &&
                          index == list.length &&
                          list.isNotEmpty) {
                        return const Center(
                          child: CircularProgressIndicator(),
                        );
                      }
                      return CardTaskWidget(
                        activitie: list[index],
                        onTap: () {
                          Get.toNamed(Routes.classActivityDetail,
                              arguments: list[index]);
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
