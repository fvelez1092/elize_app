import 'package:elize/app/modules/personal/home-personal/views/home_personal_view.dart';
import 'package:elize/app/modules/personal/personal-activitie/views/personal_activitie_view.dart';
import 'package:elize/app/modules/personal/personal-comunication/views/personal_comunication_view.dart';
import 'package:flutter/material.dart';

final Map<String, Widget> myModulesPersonal = {
  "home": const HomePersonalView(),
  '<span class="material-icons-outlined"> email </span>': PersonalComunicationView(),
  'school': const PersonalActivitieView(),
};

// final Map<String, String> modulesString = {
//   "home": "Inicio",
//   "school": "Aula",
//   "emoji_events": "Calificaciones",
//   "local_post_office": "Comunicaciones",
//   "account_balance_wallet": "Colecturía",
//   "calendar_today": "Calendario",
//   "note_alt": "Tareas"
// };

final Map<String, IconData> myIconsModulesPersonal = {
  "home": Icons.home_outlined,
  "school": Icons.school_outlined,
  '<span class="material-icons-outlined"> email </span>': Icons.email_outlined,
};

// objeto con propiedad numerico o algo parecido que acepte numerico como clave
// final Map<int, int> iconsSpeedPersonal = {
//   // lapisito de edit
//   90: Icons.edit_outlined.codePoint
// };
// si tengo Icons.edit_outlined.codePoint lo puedo convertir a icono con IconData(0xe3c9, fontFamily: 'MaterialIcons')
IconData iconDataSpeedPersonal(int codePoint) => IconData(codePoint, fontFamily: 'MaterialIcons');
