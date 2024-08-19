import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/personal/comunication/personal_comunication_response_model.dart';
import 'package:elize/app/modules/personal/personal-comunication/widgets/personal_comunication_card_widget.dart';
import 'package:elize/app/modules/representative/home/widgets/card_generic_widget.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/item_splash_widget.dart';
import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ListComunicationPersonal extends StatelessWidget {
  const ListComunicationPersonal(
      {super.key, required this.sc, required this.isRepre, required this.loading, required this.comunications});
  final ScrollController sc;
  final bool isRepre;
  final bool loading;
  final List<PersonalComunication> comunications;

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      enabled: loading && comunications.isEmpty,
      child: ListView.builder(
        controller: sc,
        key: PageStorageKey<String>(isRepre ? 'key1' : 'key2'),
        // physics: const AlwaysScrollableScrollPhysics(),
        itemCount: comunications.isEmpty ? 5 : comunications.length,
        itemBuilder: (BuildContext context, int index) {
          return Container(
            margin: EdgeInsets.only(bottom: GlobalMemory.to.padding.left),
            child: ItemSplashWidget(
              onTap: () {},
              decoration: BoxDecoration(
                color: Colors.transparent,
                borderRadius: BorderRadius.circular(borderRadius),
              ),
              child: CardGenericWidget(
                child: ComunicationCardWidget(com: comunications.isEmpty ? null : comunications[index]),
              ),
            ),
          );
        },
      ),
    );
  }
}
