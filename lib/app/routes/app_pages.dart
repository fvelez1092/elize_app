import 'package:elize/app/data/models/personal/partial_curse_response_model.dart'
    as personal_partial_curse;
import 'package:get/get.dart';

import '../data/models/global/modules_response_model.dart';
import '../data/models/personal/activity_response_model.dart';
import '../data/models/representative/activitie_response_model.dart';
import '../data/models/representative/class_room_response_model.dart';
import '../data/models/representative/comunication/representative_comunication_response_model.dart';
import '../data/models/representative/justification_response_model.dart';
import '../data/models/representative/made_payments_response_model.dart';
import '../data/models/representative/resource_response_model.dart';
import '../modules/active-chats/bindings/active_chats_binding.dart';
import '../modules/active-chats/views/active_chats_view.dart';
import '../modules/representative/comunications-chat/bindings/comunication_chat_binding.dart';
import '../modules/representative/comunications-chat/views/comunication_chat_view.dart';
import '../modules/global/acces-tipes/bindings/acces_tipes_binding.dart';
import '../modules/global/acces-tipes/views/acces_tipes_view.dart';
import '../modules/global/change-registers/bindings/change_registers_binding.dart';
import '../modules/global/change-registers/views/change_registers_view.dart';
import '../modules/global/dashboard/bindings/dashboard_binding.dart';
import '../modules/global/dashboard/views/dashboard_view.dart';
import '../modules/global/institutions/bindings/institutions_binding.dart';
import '../modules/global/institutions/views/institutions_view.dart';
import '../modules/global/login/bindings/login_binding.dart';
import '../modules/global/login/views/login_view.dart';
import '../modules/global/period/bindings/period_binding.dart';
import '../modules/global/period/views/period_view.dart';
import '../modules/global/representatives/bindings/representatives_binding.dart';
import '../modules/global/representatives/views/representatives_view.dart';
import '../modules/global/reset_password/bindings/reset_password_binding.dart';
import '../modules/global/reset_password/views/reset_password_view.dart';
import '../modules/global/splash/bindings/splash_binding.dart';
import '../modules/global/splash/views/splash_view.dart';
import '../modules/global/suggestions-mailbox/bindings/suggestions_mailbox_binding.dart';
import '../modules/global/suggestions-mailbox/views/suggestions_mailbox_view.dart';
import '../modules/global/terms-conditions/bindings/terms_conditions_binding.dart';
import '../modules/global/terms-conditions/views/terms_conditions_view.dart';
import '../modules/personal/personal-comunication-chat/bindings/personal_comunication_chat_binding.dart';
import '../modules/personal/personal-comunication-chat/views/personal_comunication_chat_view.dart';
import '../modules/personal/create-activitie/bindings/create_activity_binding.dart';
import '../modules/personal/create-activitie/views/create_activity_view.dart';
import '../modules/personal/create-resource/bindings/create_resorce_binding.dart';
import '../modules/personal/create-resource/views/create_resource_view.dart';
import '../modules/personal/home-personal/bindings/home_personal_binding.dart';
import '../modules/personal/home-personal/views/home_personal_view.dart';
import '../modules/personal/html-editor/bindings/html_editor_binding.dart';
import '../modules/personal/html-editor/views/html_editor_view.dart';
import '../modules/personal/personal-activity/bindings/personal_activity_binding.dart';
import '../modules/personal/personal-activity/views/personal_activity_view.dart';
import '../modules/personal/personal-attendance/bindings/personal_attendance_binding.dart';
import '../modules/personal/personal-attendance/views/personal_attendance_view.dart';
import '../modules/personal/personal-classroom/bindings/personal_classroom_binding.dart';
import '../modules/personal/personal-classroom/views/personal_classroom_view.dart';
import '../modules/personal/personal-comunication-detail/bindings/personal_comunication_detail_binding.dart';
import '../modules/personal/personal-comunication-detail/views/personal_comunication_detail_view.dart';
import '../modules/personal/personal-comunication/bindings/personal_comunication_binding.dart';
import '../modules/personal/personal-comunication/views/personal_comunication_view.dart';
import '../modules/personal/personal-create-comunication/bindings/personal_create_comunication_binding.dart';
import '../modules/personal/personal-create-comunication/views/personal_create_comunication_view.dart';
import '../modules/personal/personal-qualification/bindings/personal_qualification_binding.dart';
import '../modules/personal/personal-qualification/views/personal_qualification_view.dart';
import '../modules/personal/personal-resource/bindings/personal_resource_binding.dart';
import '../modules/personal/personal-resource/views/personal_resource_view.dart';
import '../modules/personal/personal-subject-dashboard/bindings/personal_subject_dashboard_binding.dart';
import '../modules/personal/personal-subject-dashboard/views/personal_subject_dashboard_view.dart';
import '../modules/personal/student-pick/bindings/student_pick_binding.dart';
import '../modules/personal/student-pick/views/student_pick_view.dart';
import '../modules/personal/individual-chats-list/bindings/individual_chats_binding.dart';
import '../modules/personal/individual-chats-list/views/individual_chats_view.dart';
import '../modules/representative/activity-history/bindings/activity_history_binding.dart';
import '../modules/representative/activity-history/views/activity_history_view.dart';
import '../modules/representative/add-files/bindings/add_files_binding.dart';
import '../modules/representative/add-files/views/add_files_view.dart';
import '../modules/representative/calendar/bindings/calendar_binding.dart';
import '../modules/representative/calendar/views/calendar_view.dart';
import '../modules/representative/class-activities/bindings/class_activities_binding.dart';
import '../modules/representative/class-activities/views/class_activities_view.dart';
import '../modules/representative/class-activity-detail/bindings/class_activity_detail_binding.dart';
import '../modules/representative/class-activity-detail/views/class_activity_detail_view.dart';
import '../modules/representative/class-activity-resourse-detail/bindings/class_activity_resourse_detail_binding.dart';
import '../modules/representative/class-activity-resourse-detail/views/class_activity_resourse_detail_view.dart';
import '../modules/representative/class-schedule/bindings/class_schedule_binding.dart';
import '../modules/representative/class-schedule/views/class_schedule_view.dart';
import '../modules/representative/collecting/bindings/collecting_binding.dart';
import '../modules/representative/collecting/views/collecting_view.dart';
import '../modules/representative/comunications-detail/bindings/comunication_detail_binding.dart';
import '../modules/representative/comunications-detail/views/comunication_detail_view.dart';
import '../modules/representative/comunications/bindings/comunications_binding.dart';
import '../modules/representative/comunications/views/comunications_view.dart';
import '../modules/representative/confirm-password/bindings/confirm_password_binding.dart';
import '../modules/representative/confirm-password/views/confirm_password_view.dart';
import '../modules/representative/create-comunication/bindings/create_comunication_binding.dart';
import '../modules/representative/create-comunication/views/create_comunication_view.dart';
import '../modules/representative/home/bindings/home_binding.dart';
import '../modules/representative/home/views/home_view.dart';
import '../modules/representative/institutional-repository/bindings/institutional_repository_binding.dart';
import '../modules/representative/institutional-repository/views/institutional_repository_view.dart';
import '../modules/representative/justification-detail/bindings/justification_detail_binding.dart';
import '../modules/representative/justification-detail/views/justification_detail_view.dart';
import '../modules/representative/pasarela/base-pasarela/bindings/pasarela_binding.dart';
import '../modules/representative/pasarela/base-pasarela/views/pasarela_view.dart';
import '../modules/representative/pasarela/info-customer/bindings/info_customer_binding.dart';
import '../modules/representative/pasarela/info-customer/views/info_customer_view.dart';
import '../modules/representative/pasarela/shoes-detail/bindings/shoes_detail_binding.dart';
import '../modules/representative/pasarela/shoes-detail/views/shoes_detail_view.dart';
import '../modules/representative/pasarela/tokenize/bindings/tokenize_binding.dart';
import '../modules/representative/pasarela/tokenize/views/tokenize_view.dart';
import '../modules/representative/justification-register/bindings/justification_register_binding.dart';
import '../modules/representative/justification-register/views/justification_register_view.dart';
import '../modules/representative/justification/bindings/justification_binding.dart';
import '../modules/representative/justification/views/justification_view.dart';
import '../modules/representative/pay-detail/bindings/pay_detail_binding.dart';
import '../modules/representative/pay-detail/views/pay_detail_view.dart';
import '../modules/representative/pay-made-register/bindings/pay_made_register_binding.dart';
import '../modules/representative/pay-made-register/views/pay_made_register_view.dart';
import '../modules/representative/pay-register/bindings/pay_register_binding.dart';
import '../modules/representative/pay-register/views/pay_register_view.dart';
import '../modules/representative/profile/bindings/profile_binding.dart';
import '../modules/representative/profile/views/profile_view.dart';
import '../modules/representative/qualification/bindings/qualification_binding.dart';
import '../modules/representative/qualification/views/qualification_view.dart';
import '../modules/representative/room-class-home/bindings/room_class_home_binding.dart';
import '../modules/representative/room-class-home/views/room_class_home_view.dart';
import '../modules/representative/room-class-resource/bindings/room_class_resource_binding.dart';
import '../modules/representative/room-class-resource/views/room_class_resource_view.dart';
import '../modules/representative/room-class-task/bindings/room_class_task_binding.dart';
import '../modules/representative/room-class-task/views/room_class_task_view.dart';
import '../modules/representative/room-class/bindings/room_class_binding.dart';
import '../modules/representative/room-class/views/room_class_view.dart';
import '../modules/representative/room_class_dashboard/bindings/room_class_dashboard_binding.dart';
import '../modules/representative/room_class_dashboard/views/room_class_dashboard_view.dart';
import '../modules/representative/school-supplies/bindings/school_supplies_binding.dart';
import '../modules/representative/school-supplies/views/school_supplies_view.dart';
import '../modules/representative/task/bindings/task_binding.dart';
import '../modules/representative/task/views/task_view.dart';

// nuevas rutas del estudiante
import '../modules/student/comunications/bindings/comunications_binding.dart';
import '../modules/student/comunications/views/student_comunications_view.dart';

import '../modules/student/home-student/bindings/student_home_binding.dart';
import '../modules/student/home-student/views/student_home_view.dart';

import '../modules/student/comunications-detail/bindings/comunication_detail_binding.dart';
import '../modules/student/comunications-detail/views/student_comunication_detail_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const initial = Routes.splash;
  // static const initial = Routes.classSchedule;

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
      page: () => const RepresentativeComunicationsView(),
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
      page: () => const PayDetailView(),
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
      name: _Paths.personalCreateActivitie,
      page: () => const CreateActivityView(),
      arguments: Activity,
      binding: CreateActivityBinding(),
    ),
    GetPage(
      name: _Paths.personalCreateResource,
      page: () => const CreateResourceView(),
      binding: CreateResourceBinding(),
    ),
    GetPage(
      name: _Paths.personalHome,
      page: () => const HomePersonalView(),
      binding: HomePersonalBinding(),
    ),
    GetPage(
      name: _Paths.personalComunication,
      page: () => const PersonalComunicationView(),
      binding: PersonalComunicationBinding(),
    ),
    GetPage(
      name: _Paths.personalIndividualChats,
      page: () => const IndividualChatsView(),
      binding: IndividualChatsBinding(),
    ),
    GetPage(
      name: _Paths.personalStudentPick,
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
      name: _Paths.personalSubjectDashboard,
      page: () => const PersonalSubjectDashboardView(),
      arguments: personal_partial_curse.Clase,
      binding: PersonalSubjectDashboardBinding(),
    ),
    GetPage(
      name: _Paths.personalActivity,
      page: () => const PersonalActivitieView(),
      arguments: int,
      binding: PersonalActivitieBinding(),
    ),
    GetPage(
      name: _Paths.personalQualification,
      page: () => const PersonalQualificationView(),
      arguments: Map<String, int>,
      binding: PersonalQualificationBinding(),
    ),
    GetPage(
      name: _Paths.htmlEditor,
      // page: () => HtmlEditorView(),
      page: () => MyHtmlEditorView(),
      arguments: String,
      binding: HtmlEditorBinding(),
    ),
    GetPage(
      name: _Paths.personalResource,
      page: () => const PersonalResourceView(),
      binding: PersonalResourceBinding(),
    ),
    GetPage(
      name: _Paths.institutionalRepository,
      page: () => const InstitutionalRepositoryView(),
      binding: InstitutionalRepositoryBinding(),
    ),
    GetPage(
      name: _Paths.perosnalAttendace,
      page: () => const PersonalAttendanceView(),
      binding: PersonalAttendanceBinding(),
    ),
    GetPage(
      name: _Paths.personalComunicationDetail,
      page: () => const PersonalComunicationDetailView(),
      binding: PersonalComunicationDetailBinding(),
    ),
    GetPage(
      name: _Paths.personalCreateComunication,
      page: () => const PersonalCreateComunicationView(),
      binding: PersonalCreateComunicationBinding(),
    ),
    GetPage(
      name: _Paths.schoolSupplies,
      page: () => const SchoolSuppliesView(),
      binding: SchoolSuppliesBinding(),
    ),
    GetPage(
      name: _Paths.classSchedule,
      page: () => const ClassScheduleView(),
      binding: ClassScheduleBinding(),
    ),
    GetPage(
      name: _Paths.comunicationChat,
      page: () => const ComunicationChatView(),
      binding: ComunicationChatBinding(),
      arguments: Comunication,
    ),
    GetPage(
      name: _Paths.personalComunicationChat,
      page: () => const PersonalComunicationChatView(),
      binding: PersonalComunicationChatBinding(),
      // ✅ FIX: Removido arguments - GetX maneja argumentos dinámicamente
    ),
    GetPage(
      name: _Paths.createComunication,
      page: () => const CreateComunicationView(),
      binding: CreateComunicationBinding(),
    ),
    GetPage(
      name: _Paths.activeChats,
      page: () => const ActiveChatsView(),
      binding: ActiveChatsBinding(),
    ),
    GetPage(
      name: _Paths.studentComunications,
      page: () => const StudentComunicationsView(),
      binding: StudentComunicationsBinding(),
    ),
    GetPage(
      name: _Paths.studentHome,
      page: () => const StudentHomeView(),
      binding: StudentHomeBinding(),
    ),
    GetPage(
      name: _Paths.studentComunicationDetail,
      page: () => const StudentComunicationDetailView(),
      binding: StudentComunicationDetailBinding(),
    ),
    // Pasarela routes
    GetPage(
      name: _Paths.pasarela,
      page: () => const PasarelaView(),
      binding: PasarelaBinding(),
    ),
    GetPage(
      name: _Paths.infoCustomer,
      page: () => const InfoCustomerView(),
      binding: InfoCustomerBinding(),
    ),
    GetPage(
      name: _Paths.shoesDetail,
      page: () => const ShoesDetailView(),
      binding: ShoesDetailBinding(),
    ),
    GetPage(
      name: _Paths.tokenize,
      page: () => const TokenizeView(),
      binding: TokenizeBinding(),
    ),
  ];
}
