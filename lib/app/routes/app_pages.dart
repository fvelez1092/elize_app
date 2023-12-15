import 'package:elize/app/data/models/activitie_response_model.dart';
import 'package:elize/app/data/models/class_room_response_model.dart';
import 'package:elize/app/data/models/comunication_response_model.dart';
import 'package:elize/app/data/models/justification_response_model.dart';
import 'package:elize/app/data/models/made_payments_response_model.dart';
import 'package:elize/app/data/models/modules_response_model.dart';
import 'package:elize/app/data/models/resource_response_model.dart';
import 'package:elize/app/modules/acces-tipes/bindings/acces_tipes_binding.dart';
import 'package:elize/app/modules/acces-tipes/views/acces_tipes_view.dart';
import 'package:elize/app/modules/activity-history/bindings/activity_history_binding.dart';
import 'package:elize/app/modules/activity-history/views/activity_history_view.dart';
import 'package:elize/app/modules/add-files/bindings/add_files_binding.dart';
import 'package:elize/app/modules/add-files/views/add_files_view.dart';
import 'package:elize/app/modules/calendar/bindings/calendar_binding.dart';
import 'package:elize/app/modules/calendar/views/calendar_view.dart';
import 'package:elize/app/modules/change-registers/bindings/change_registers_binding.dart';
import 'package:elize/app/modules/change-registers/views/change_registers_view.dart';
import 'package:elize/app/modules/class-activities/bindings/class_activities_binding.dart';
import 'package:elize/app/modules/class-activities/views/class_activities_view.dart';
import 'package:elize/app/modules/class-activity-detail/bindings/class_activity_detail_binding.dart';
import 'package:elize/app/modules/class-activity-detail/views/class_activity_detail_view.dart';
import 'package:elize/app/modules/class-activity-resourse-detail/bindings/class_activity_resourse_detail_binding.dart';
import 'package:elize/app/modules/class-activity-resourse-detail/views/class_activity_resourse_detail_view.dart';
import 'package:elize/app/modules/collecting/bindings/collecting_binding.dart';
import 'package:elize/app/modules/collecting/views/collecting_view.dart';
import 'package:elize/app/modules/comunications-detail/bindings/comunication_detail_binding.dart';
import 'package:elize/app/modules/comunications-detail/views/comunication_detail_view.dart';
import 'package:elize/app/modules/comunications/bindings/comunications_binding.dart';
import 'package:elize/app/modules/comunications/views/comunications_view.dart';
import 'package:elize/app/modules/confirm-password/bindings/confirm_password_binding.dart';
import 'package:elize/app/modules/confirm-password/views/confirm_password_view.dart';
import 'package:elize/app/modules/dashboard/bindings/dashboard_binding.dart';
import 'package:elize/app/modules/dashboard/views/dashboard_view.dart';
import 'package:elize/app/modules/home/bindings/home_binding.dart';
import 'package:elize/app/modules/home/views/home_view.dart';
import 'package:elize/app/modules/institutions/bindings/institutions_binding.dart';
import 'package:elize/app/modules/institutions/views/institutions_view.dart';
import 'package:elize/app/modules/justification-detail/bindings/justification_detail_binding.dart';
import 'package:elize/app/modules/justification-detail/views/justification_detail_view.dart';
import 'package:elize/app/modules/justification-register/bindings/justification_register_binding.dart';
import 'package:elize/app/modules/justification-register/views/justification_register_view.dart';
import 'package:elize/app/modules/justification/bindings/justification_binding.dart';
import 'package:elize/app/modules/justification/views/justification_view.dart';
import 'package:elize/app/modules/login/bindings/login_binding.dart';
import 'package:elize/app/modules/login/views/login_view.dart';
import 'package:elize/app/modules/pay-detail/bindings/pay_detail_binding.dart';
import 'package:elize/app/modules/pay-detail/views/pay_detail_view.dart';
import 'package:elize/app/modules/pay-made-register/bindings/pay_made_register_binding.dart';
import 'package:elize/app/modules/pay-made-register/views/pay_made_register_view.dart';
import 'package:elize/app/modules/pay-register/bindings/pay_register_binding.dart';
import 'package:elize/app/modules/pay-register/views/pay_register_view.dart';
import 'package:elize/app/modules/period/bindings/period_binding.dart';
import 'package:elize/app/modules/period/views/period_view.dart';
import 'package:elize/app/modules/personal/create-activitie/bindings/create_activitie_binding.dart';
import 'package:elize/app/modules/personal/create-activitie/views/create_activitie_view.dart';
import 'package:elize/app/modules/personal/create-resource/bindings/create_resorce_binding.dart';
import 'package:elize/app/modules/personal/create-resource/views/create_resource_view.dart';
import 'package:elize/app/modules/personal/home-personal/bindings/home_personal_binding.dart';
import 'package:elize/app/modules/personal/home-personal/views/home_personal_view.dart';
import 'package:elize/app/modules/personal/personal-classroom/bindings/personal_classroom_binding.dart';
import 'package:elize/app/modules/personal/personal-classroom/views/personal_classroom_view.dart';
import 'package:elize/app/modules/personal/personal-comunication/bindings/personal_comunication_binding.dart';
import 'package:elize/app/modules/personal/personal-comunication/views/personal_comunication_view.dart';
import 'package:elize/app/modules/personal/personal-subject-dashboard/bindings/personal_subject_dashboard_binding.dart';
import 'package:elize/app/modules/personal/personal-subject-dashboard/views/personal_subject_dashboard_view.dart';
import 'package:elize/app/modules/personal/student-pick/bindings/student_pick_binding.dart';
import 'package:elize/app/modules/personal/student-pick/views/student_pick_view.dart';
import 'package:elize/app/modules/personal/subject-list-personal/bindings/subject_list_personal_binding.dart';
import 'package:elize/app/modules/personal/subject-list-personal/views/subject_list_personal_view.dart';
import 'package:elize/app/modules/profile/bindings/profile_binding.dart';
import 'package:elize/app/modules/profile/views/profile_view.dart';
import 'package:elize/app/modules/qualification/bindings/qualification_binding.dart';
import 'package:elize/app/modules/qualification/views/qualification_view.dart';
import 'package:elize/app/modules/representatives/bindings/representatives_binding.dart';
import 'package:elize/app/modules/representatives/views/representatives_view.dart';
import 'package:elize/app/modules/reset_password/bindings/reset_password_binding.dart';
import 'package:elize/app/modules/reset_password/views/reset_password_view.dart';
import 'package:elize/app/modules/room-class-home/bindings/room_class_home_binding.dart';
import 'package:elize/app/modules/room-class-home/views/room_class_home_view.dart';
import 'package:elize/app/modules/room-class-resource/bindings/room_class_resource_binding.dart';
import 'package:elize/app/modules/room-class-resource/views/room_class_resource_view.dart';
import 'package:elize/app/modules/room-class-task/bindings/room_class_task_binding.dart';
import 'package:elize/app/modules/room-class-task/views/room_class_task_view.dart';
import 'package:elize/app/modules/room-class/bindings/room_class_binding.dart';
import 'package:elize/app/modules/room-class/views/room_class_view.dart';
import 'package:elize/app/modules/room_class_dashboard/bindings/room_class_dashboard_binding.dart';
import 'package:elize/app/modules/room_class_dashboard/views/room_class_dashboard_view.dart';
import 'package:elize/app/modules/splash/bindings/splash_binding.dart';
import 'package:elize/app/modules/splash/views/splash_view.dart';
import 'package:elize/app/modules/suggestions-mailbox/bindings/suggestions_mailbox_binding.dart';
import 'package:elize/app/modules/suggestions-mailbox/views/suggestions_mailbox_view.dart';
import 'package:elize/app/modules/task/bindings/task_binding.dart';
import 'package:elize/app/modules/task/views/task_view.dart';
import 'package:elize/app/modules/terms-conditions/bindings/terms_conditions_binding.dart';
import 'package:elize/app/modules/terms-conditions/views/terms_conditions_view.dart';
import 'package:get/get.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const initial = Routes.splash;

  static final routes = [
    GetPage(
      name: _Paths.dashboard,
      page: () => DashboardView(),
      arguments: ModulesResponse,
      binding: DashboardBinding(),
    ),
    GetPage(
      name: _Paths.login,
      page: () => const LoginView(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: _Paths.splash,
      page: () => const SplashView(),
      binding: SplashBinding(),
    ),
    GetPage(
      name: _Paths.resetPassword,
      page: () => ResetPasswordView(),
      binding: ResetPasswordBinding(),
    ),
    GetPage(
      name: _Paths.institutions,
      page: () => const InstitutionsView(),
      binding: InstitutionsBinding(),
    ),
    GetPage(
      name: _Paths.representatives,
      page: () => const RepresentativesView(),
      binding: RepresentativesBinding(),
    ),
    GetPage(
      name: _Paths.accessTypes,
      page: () => const AccesTipesView(),
      binding: AccesTipesBinding(),
    ),
    GetPage(
      name: _Paths.home,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: _Paths.roomClass,
      page: () => const RoomClassView(),
      binding: RoomClassBinding(),
    ),
    GetPage(
      name: _Paths.classActivities,
      page: () => ClassActivitiesView(),
      arguments: ClassRoom,
      binding: ClassActivitiesBinding(),
    ),
    GetPage(
      name: _Paths.classActivityDetail,
      page: () => ClassActivityDetailView(),
      arguments: Activitie,
      binding: ClassActivityDetailBinding(),
    ),
    GetPage(
      name: _Paths.comunications,
      page: () => const ComunicationsView(),
      binding: ComunicationsBinding(),
    ),
    GetPage(
      name: _Paths.comunicationDetail,
      page: () => const ComunicationDetailView(),
      arguments: Comunication,
      binding: ComunicationDetailBinding(),
    ),
    GetPage(
      name: _Paths.confirmPassword,
      page: () => ConfirmPasswordView(),
      binding: ConfirmPasswordBinding(),
    ),
    GetPage(
      name: _Paths.addFiles,
      page: () => const AddFilesView(),
      arguments: const {},
      binding: AddFilesBinding(),
    ),
    GetPage(
      name: _Paths.classActivityResourceDetail,
      page: () => const ClassActivityResourseDetailView(),
      arguments: Resource,
      binding: ClassActivityResourseDetailBinding(),
    ),
    GetPage(
      name: _Paths.qualification,
      page: () => const QualificationView(),
      binding: QualificationBinding(),
    ),
    GetPage(
      name: _Paths.calendar,
      page: () => CalendarView(),
      binding: CalendarBinding(),
    ),
    GetPage(
      name: _Paths.collecting,
      page: () => CollectingView(),
      binding: CollectingBinding(),
    ),
    GetPage(
      name: _Paths.activityHistory,
      page: () => const ActivityHistoryView(),
      arguments: Activitie,
      binding: ActivityHistoryBinding(),
    ),
    GetPage(
      name: _Paths.profile,
      page: () => const ProfileView(),
      binding: ProfileBinding(),
    ),
    GetPage(
      name: _Paths.suggestionsMailbox,
      page: () => SuggestionsMailboxView(),
      binding: SuggestionsMailboxBinding(),
    ),
    GetPage(
      name: _Paths.termsConditions,
      page: () => const TermsConditionsView(),
      binding: TermsConditionsBinding(),
    ),
    GetPage(
      name: _Paths.changeResgiters,
      page: () => const ChangeRegistersView(),
      binding: ChangeRegistersBinding(),
    ),
    GetPage(
      name: _Paths.payDetail,
      page: () => PayDetailView(),
      binding: PayDetailBinding(),
    ),
    GetPage(
      name: _Paths.payRegister,
      page: () => PayRegisterView(),
      binding: PayRegisterBinding(),
    ),
    GetPage(
      name: _Paths.payMadeRegister,
      page: () => PayMadeRegisterView(),
      arguments: MadePayment,
      binding: PayMadeRegisterBinding(),
    ),
    GetPage(
      name: _Paths.task,
      page: () => const TaskView(),
      binding: TaskBinding(),
    ),
    GetPage(
      name: _Paths.dashboardRoomClass,
      page: () => const DashboardRoomClassView(),
      arguments: ClassRoom,
      binding: DashboardRoomClassBinding(),
    ),
    GetPage(
      name: _Paths.roomClassHome,
      page: () => const RoomClassHomeView(),
      binding: RoomClassHomeBinding(),
    ),
    GetPage(
      name: _Paths.roomClassTask,
      page: () => const RoomClassTaskView(),
      binding: RoomClassTaskBinding(),
    ),
    GetPage(
      name: _Paths.roomClassResource,
      page: () => const RoomClassResourceView(),
      binding: RoomClassResourceBinding(),
    ),
    GetPage(
      name: _Paths.period,
      page: () => const PeriodView(),
      binding: PeriodBinding(),
    ),
    GetPage(
      name: _Paths.justification,
      page: () => const JustificationView(),
      binding: JustificationBinding(),
    ),
    GetPage(
      name: _Paths.justificationDetail,
      arguments: Justification,
      page: () => const JustificationDetailView(),
      binding: JustificationDetailBinding(),
    ),
    GetPage(
      name: _Paths.justificationRegister,
      page: () => const JustificationRegisterView(),
      binding: JustificationRegisterBinding(),
    ),
    GetPage(
      name: _Paths.createActivitie,
      page: () => const CreateActivitieView(),
      binding: CreateActivitieBinding(),
    ),
    GetPage(
      name: _Paths.createResource,
      page: () => const CreateResourceView(),
      binding: CreateResourceBinding(),
    ),
    GetPage(
      name: _Paths.homePersonal,
      page: () => const HomePersonalView(),
      binding: HomePersonalBinding(),
    ),
    GetPage(
      name: _Paths.personmalComunication,
      page: () => PersonalComunicationView(),
      binding: PersonalComunicationBinding(),
    ),
    GetPage(
      name: _Paths.studentPick,
      page: () => const StudentPickView(),
      binding: StudentPickBinding(),
    ),
    GetPage(
      name: _Paths.personalClassroom,
      page: () => PersonalClassRoomView(),
      arguments: int,
      binding: PersonalClassRoomBinding(),
    ),
    GetPage(
      name: _Paths.personalSubjetList,
      page: () => const SubjectListPersonalView(),
      binding: SubjectListPersonalBinding(),
    ),
    GetPage(
      name: _Paths.personalSubjectDashboard,
      page: () => const PersonalSubjectDashboardView(),
      arguments: int,
      binding: PersonalSubjectDashboardBinding(),
    ),
  ];
}
