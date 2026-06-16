import 'package:flutter/material.dart';
import 'package:apartment_hub/features/manager/screens/manager_dashboard_screen.dart';
import 'features/splash/screens/splash_screen.dart';
import 'features/auth/screens/login_screen.dart';
import 'features/auth/screens/role_selection_screen.dart';
import 'features/auth/screens/forgot_password_screen.dart';
import 'features/auth/screens/otp_verification_screen.dart';
import 'features/auth/screens/reset_password_screen.dart';
import 'features/apartment_registration/screens/register_apartment_screen.dart';
import 'features/apartment_registration/screens/apartment_registration_success_screen.dart';
import 'features/apartment_registration/screens/apartment_approval_status_screen.dart';
import 'features/vendor_registration/screens/register_vendor_screen.dart';
import 'features/vendor_registration/screens/vendor_registration_success_screen.dart';
import 'features/vendor_registration/screens/vendor_approval_status_screen.dart';
import 'features/manager/screens/create_block_screen.dart';
import 'features/manager/screens/block_management_screen.dart';
import 'features/manager/screens/flat_management_screen.dart';
import 'features/manager/screens/generate_flats_screen.dart';
import 'features/manager/screens/flat_details_screen.dart';
import 'features/manager/screens/communication_center_screen.dart';
import 'features/manager/screens/create_announcement_screen.dart';
import 'features/manager/screens/create_notice_screen.dart';
import 'features/manager/screens/delivery_reports_screen.dart';
import 'features/manager/screens/emergency_alert_screen.dart';
import 'features/manager/screens/generate_maintenance_bill_screen.dart';
import 'features/manager/screens/invite_resident_screen.dart';
import 'features/manager/screens/maintenance_dashboard_screen.dart';
import 'features/manager/screens/manager_profile_screen.dart';
import 'features/manager/screens/notice_details_screen.dart';
import 'features/manager/screens/notice_preview_screen.dart';
import 'features/manager/screens/resident_details_screen.dart';
import 'features/manager/screens/resident_management_screen.dart';
import 'features/manager/screens/scheduled_messages_screen.dart';
import 'features/manager/screens/sent_notices_screen.dart';
import 'features/account_settings/screens/settings_home_screen.dart';
import 'features/account_settings/screens/about_application_screen.dart';
import 'features/account_settings/screens/account_settings_screen.dart';
import 'features/account_settings/screens/active_sessions_screen.dart';
import 'features/account_settings/screens/apartment_settings_screen.dart';
import 'features/account_settings/screens/change_password_screen.dart';
import 'features/account_settings/screens/emergency_settings_screen.dart';
import 'features/account_settings/screens/help_support_screen.dart';
import 'features/account_settings/screens/language_settings_screen.dart';
import 'features/account_settings/screens/notification_settings_screen.dart';
import 'features/account_settings/screens/privacy_settings_screen.dart';
import 'features/account_settings/screens/security_settings_screen.dart';
import 'features/account_settings/screens/support_ticket_screen.dart';
import 'features/account_settings/screens/theme_settings_screen.dart';
import 'features/vendor_registration/screens/accept_job_confirmation_screen.dart';
import 'features/vendor_registration/screens/active_jobs_screen.dart';
import 'features/vendor_registration/screens/availability_management_screen.dart';
import 'features/vendor_registration/screens/completed_jobs_screen.dart';
import 'features/vendor_registration/screens/complete_job_screen.dart';
import 'features/vendor_registration/screens/document_management_screen.dart';
import 'features/vendor_registration/screens/earnings_dashboard_screen.dart';
import 'features/vendor_registration/screens/job_details_screen.dart';
import 'features/vendor_registration/screens/job_history_details_screen.dart';
import 'features/vendor_registration/screens/ratings_reviews_screen.dart';
import 'features/vendor_registration/screens/request_details_screen.dart';
import 'features/vendor_registration/screens/service_management_screen.dart';
import 'features/vendor_registration/screens/service_requests_screen.dart';
import 'features/vendor_registration/screens/transaction_history_screen.dart';
import 'features/vendor_registration/screens/vendor_dashboard_screen.dart';
import 'features/vendor_registration/screens/vendor_notifications_screen.dart';
import 'features/vendor_registration/screens/vendor_profile_screen.dart';
import 'features/vendor_registration/screens/vendor_support_screen.dart';
import 'features/vendor_registration/screens/work_in_progress_screen.dart';
import 'features/resident/screens/book_service_screen.dart';
import 'features/resident/widgets/bottom_navigation_widget.dart';
import 'features/resident/screens/create_complaint_screen.dart';
import 'features/resident/screens/create_private_event_screen.dart';
import 'features/resident/screens/event_details_hosted_screen.dart';
import 'features/resident/screens/event_invitation_received_screen.dart';
import 'features/resident/screens/invitation_preview_screen.dart';
import 'features/resident/screens/my_event_invitations_screen.dart';
import 'features/resident/screens/my_hosted_events_screen.dart';
import 'features/resident/screens/payment_submission_screen.dart';
import 'features/resident/screens/resident_complaints_screen.dart';
import 'features/resident/screens/resident_dashboard_screen.dart';
import 'features/resident/screens/resident_events_screen.dart';
import 'features/resident/screens/resident_maintenance_screen.dart';
import 'features/resident/screens/resident_notices_screen.dart';
import 'features/resident/screens/resident_profile_screen.dart';
import 'features/resident/screens/select_invitees_screen.dart';
import 'features/resident/screens/sent_invitations_screen.dart';
import 'features/resident/screens/services_home_screen.dart';
import 'features/resident/screens/visitor_approval_screen.dart';
import 'features/security/screens/active_visitors_screen.dart';
import 'features/security/screens/approved_visitors_screen.dart';
import 'features/security/screens/delivery_history_screen.dart';
import 'features/security/screens/emergency_contacts_screen.dart';
import 'features/security/screens/entry_confirmation_screen.dart';
import 'features/security/screens/exit_confirmation_screen.dart';
import 'features/security/screens/incident_reporting_screen.dart';
import 'features/security/screens/new_delivery_entry_screen.dart';
import 'features/security/screens/new_visitor_entry_screen.dart';
import 'features/security/screens/pending_approvals_screen.dart';
import 'features/security/screens/security_dashboard_screen.dart';
import 'features/security/screens/security_profile_screen.dart';
import 'features/security/screens/shift_handover_screen.dart';
import 'features/security/screens/visitor_details_screen.dart';
import 'features/manager/screens/add_security_screen.dart';
import 'features/manager/screens/security_management_screen.dart';
import 'features/manager/screens/security_details_screen.dart';
import 'features/manager/screens/vendor_management_screen.dart';
import 'features/manager/screens/vendor_details_screen.dart';
import 'features/manager/screens/assign_vendor_screen.dart';
import 'features/manager/screens/payment_verification_screen.dart';
import 'features/manager/screens/payment_details_screen.dart';
import 'package:apartment_hub/features/security/screens/parcel_list_screen.dart';
import 'package:apartment_hub/features/security/screens/parcel_details_screen.dart';
import 'package:apartment_hub/features/security/screens/parcel_collection_screen.dart';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ApartmentHub',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6C5CE7),
        ),
      ),

      initialRoute: '/',

      routes: {
        '/': (context) => const SplashScreen(),
        '/login': (context) => const LoginScreen(),
       '/role-selection': (context) => const RoleSelectionScreen(),
        '/forgot-password': (context) =>
        const ForgotPasswordScreen(),
        '/otp-verification': (context) =>
        const OTPVerificationScreen(),
        '/reset-password': (context) =>
        const ResetPasswordScreen(),
        '/register-apartment': (context) =>
        const RegisterApartmentScreen(),
        '/apartment-registration-success': (context) =>
        const ApartmentRegistrationSuccessScreen(),
        '/apartment-approval-status': (context) =>
        const ApartmentApprovalStatusScreen(),
        '/register-vendor': (context) =>
        const RegisterVendorScreen(),
        '/vendor-registration-success': (context) =>
        const VendorRegistrationSuccessScreen(),
        '/vendor-approval-status': (context) =>
        const VendorApprovalStatusScreen(),
        '/manager-dashboard': (context) =>
        const ManagerDashboardScreen(),
        '/create-block': (context) =>
        const CreateBlockScreen(),
        '/block-management': (context) => const BlockManagementScreen(),
        '/flat-management': (context) => const FlatManagementScreen(),
        '/generate-flats': (context) => const GenerateFlatsScreen(),
        '/create-announcement': (context) => const CreateAnnouncementScreen(),
        '/communication-center': (context) => const CommunicationCenterScreen(),
        '/create-notice': (context) => const CreateNoticeScreen(),
        '/delivery-reports': (context) => const DeliveryReportsScreen(),
        '/emergency-alert': (context) => const EmergencyAlertScreen(),
        '/generate-maintenance-bill': (context) =>
        const GenerateMaintenanceBillScreen(),
        '/invite-resident': (context) => const InviteResidentScreen(),
        '/maintenance-dashboard': (context) =>
        const MaintenanceDashboardScreen(),
        '/manager-profile': (context) => const ManagerProfileScreen(),
        '/notice-details': (context) => const NoticeDetailsScreen(),
        '/notice-preview': (context) => const NoticePreviewScreen(),
        '/resident-details': (context) => const ResidentDetailsScreen(),
        '/resident-management': (context) => const ResidentManagementScreen(),
        '/scheduled-messages': (context) => const ScheduledMessagesScreen(),
        '/sent-notices': (context) => const SentNoticesScreen(),
        '/settings-home': (context) => const SettingsHomeScreen(),
        '/about-application': (context) => const AboutApplicationScreen(),
        '/account-settings': (context) => const AccountSettingsScreen(),
        '/active-sessions': (context) => const ActiveSessionsScreen(),
        '/apartment-settings': (context) => const ApartmentSettingsScreen(),
        '/change-password': (context) => const ChangePasswordScreen(),
        '/emergency-settings': (context) => const EmergencySettingsScreen(),
        '/help-support': (context) => const HelpSupportScreen(),
        '/language-settings': (context) => const LanguageSettingsScreen(),
        '/notification-settings-main': (context) =>
        const NotificationSettingsScreen(),
        '/privacy-settings': (context) =>
        const PrivacySettingsScreen(),
        '/security-settings': (context) =>
        const SecuritySettingsScreen(),
        '/support-ticket': (context) =>
        const SupportTicketScreen(),
        '/theme-settings': (context) =>
        const ThemeSettingsScreen(),
        '/accept-job-confirmation': (context) =>
        const AcceptJobConfirmationScreen(),
        '/active-jobs': (context) =>
        const ActiveJobsScreen(),
        '/availability-management': (context) =>
        const AvailabilityManagementScreen(),
        '/completed-jobs': (context) =>
        const CompletedJobsScreen(),
        '/complete-job': (context) =>
        const CompleteJobScreen(),
        '/document-management': (context) =>
        const DocumentManagementScreen(),
        '/earnings-dashboard': (context) =>
        const EarningsDashboardScreen(),
        '/job-details': (context) =>
        const JobDetailsScreen(),
        '/job-history-details': (context) =>
        const JobHistoryDetailsScreen(),
        '/ratings-reviews': (context) =>
        const RatingsReviewsScreen(),
        '/request-details': (context) =>
        const RequestDetailsScreen(),
        '/service-management': (context) =>
        const ServiceManagementScreen(),
        '/service-requests': (context) =>
        const ServiceRequestsScreen(),
        '/transaction-history': (context) =>
        const TransactionHistoryScreen(),
        '/vendor-dashboard': (context) =>
        const VendorDashboardScreen(),
       '/vendor-notifications': (context) =>
       const VendorNotificationsScreen(),
       '/vendor-profile': (context) =>
       const VendorProfileScreen(),
       '/vendor-support': (context) =>
       const VendorSupportScreen(),
       '/work-in-progress': (context) =>
       const WorkInProgressScreen(),
       '/book-service': (context) => const BookServiceScreen(),
       '/create-complaint': (context) =>
       const CreateComplaintScreen(),
       '/create-private-event': (context) => const CreatePrivateEventScreen(),
       '/event-details-hosted': (context) =>
       const EventDetailsHostedScreen(),
       '/event-invitation-received': (context) => const EventInvitationReceivedScreen(),
       '/invitation-preview': (context) => const InvitationPreviewScreen(),
       '/my-event-invitations': (context) => const MyEventInvitationsScreen(),
       '/my-hosted-events': (context) => const MyHostedEventsScreen(),
       '/payment-submission': (context) => const PaymentSubmissionScreen(),
       '/resident-complaints': (context) => const ResidentComplaintsScreen(),
       '/resident-dashboard': (context) => const ResidentDashboardScreen(),
       '/resident-events': (context) => const ResidentEventsScreen(),
       '/resident-maintenance': (context) => const ResidentMaintenanceScreen(),
       '/resident-notices': (context) => const ResidentNoticesScreen(),
       '/resident-profile': (context) => const ResidentProfileScreen(),
       '/select-invitees': (context) => const SelectInviteesScreen(),
       '/sent-invitations': (context) => const SentInvitationsScreen(),
       '/services-home': (context) => const ServicesHomeScreen(),
       '/visitor-approval': (context) => const VisitorApprovalScreen(),
       '/active-visitors': (context) => const ActiveVisitorsScreen(),
       '/approved-visitors': (context) => const ApprovedVisitorsScreen(),
       '/delivery-history': (context) => const DeliveryHistoryScreen(),
       '/emergency-contacts': (context) => const EmergencyContactsScreen(),
       '/entry-confirmation': (context) => const EntryConfirmationScreen(),
       '/exit-confirmation': (context) => const ExitConfirmationScreen(),
       '/incident-reporting': (context) => const IncidentReportingScreen(),
       '/new-delivery-entry': (context) => const NewDeliveryEntryScreen(),
       '/new-visitor-entry': (context) => const NewVisitorEntryScreen(),
       '/pending-approvals': (context) => const PendingApprovalsScreen(),
       '/security-dashboard': (context) => const SecurityDashboardScreen(),
       '/security-profile': (context) => const SecurityProfileScreen(),
       '/shift-handover': (context) => const ShiftHandoverScreen(),
       '/visitor-details': (context) => const VisitorDetailsScreen(),
       '/add-security': (context) => const AddSecurityScreen(),
       '/parcel-list': (context) => const ParcelListScreen(),

       '/parcel-details': (context) => const ParcelDetailsScreen(),

       '/parcel-collection': (context) => const ParcelCollectionScreen(),
       '/security-management': (context) =>
       const SecurityManagementScreen(),

       '/security-details': (context) =>
       const SecurityDetailsScreen(),

       '/vendor-management': (context) =>
       const VendorManagementScreen(),

       '/vendor-details': (context) =>
       const VendorDetailsScreen(),

       '/assign-vendor': (context) =>
       const AssignVendorScreen(),

       '/payment-verification': (context) =>
       const PaymentVerificationScreen(),

       '/payment-details': (context) =>
       const PaymentDetailsScreen(),
      },


    );
  }
}