import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:school_saas_parent/core/school_core/school_core.dart';
import 'dashboard_screen.dart';

class AppHomeScreen extends StatefulWidget {
  final Color brandColor;

  const AppHomeScreen({super.key, required this.brandColor});

  @override
  State<AppHomeScreen> createState() => _AppHomeScreenState();
}

class _AppHomeScreenState extends State<AppHomeScreen> {
  static const List<CrudModuleConfig> _modules = [
    CrudModuleConfig(
      title: 'Child Attendance',
      endpoint: ApiEndpoints.studentAttendance,
      icon: Icons.event_available_rounded,
      primaryField: 'studentName',
      secondaryFields: ['date', 'status'],
    ),
    CrudModuleConfig(
      title: 'Fee Payment',
      endpoint: ApiEndpoints.feeSummary,
      icon: Icons.payments_rounded,
      primaryField: 'studentName',
      secondaryFields: ['totalDue', 'paidAmount', 'status'],
    ),
    CrudModuleConfig(
      title: 'Exam Results',
      endpoint: ApiEndpoints.examResults,
      icon: Icons.emoji_events_rounded,
      primaryField: 'examName',
      secondaryFields: ['subjectName', 'grade'],
    ),
    CrudModuleConfig(
      title: 'Teacher Chat',
      endpoint: ApiEndpoints.parentNotices,
      icon: Icons.forum_rounded,
      primaryField: 'title',
      secondaryFields: ['message', 'createdDate'],
      createEndpoint: '/api/GrievanceHelpdesk/CreateTicket',
      formFields: [
        CrudFieldSpec(key: 'title', label: 'Subject'),
        CrudFieldSpec(key: 'category', label: 'Category', type: CrudFieldType.dropdown, options: ['Academic', 'Attendance', 'Fee', 'Transport', 'General']),
        CrudFieldSpec(key: 'description', label: 'Message', type: CrudFieldType.multiline),
      ],
    ),
    CrudModuleConfig(
      title: 'Notifications',
      endpoint: ApiEndpoints.parentNotifications,
      icon: Icons.notifications_active_rounded,
      primaryField: 'title',
      secondaryFields: ['body', 'createdDate'],
    ),
    CrudModuleConfig(
      title: 'Transport',
      endpoint: ApiEndpoints.transportRoutes,
      icon: Icons.directions_bus_rounded,
      primaryField: 'routeName',
      secondaryFields: ['startPoint', 'endPoint'],
    ),
    CrudModuleConfig(
      title: 'Fee Receipts',
      endpoint: ApiEndpoints.feeReceipts,
      icon: Icons.receipt_long_rounded,
      primaryField: 'receiptNumber',
      secondaryFields: ['studentName', 'amount', 'paymentDate'],
    ),
    CrudModuleConfig(
      title: 'Homework',
      endpoint: ApiEndpoints.assignments,
      icon: Icons.assignment_rounded,
      primaryField: 'title',
      secondaryFields: ['subjectName', 'dueDate', 'status'],
    ),
    CrudModuleConfig(
      title: 'Timetable',
      endpoint: '/api/Timetable',
      icon: Icons.schedule_rounded,
      primaryField: 'subjectName',
      secondaryFields: ['className', 'dayOfWeek', 'startTime'],
    ),
    CrudModuleConfig(
      title: 'Library Books',
      endpoint: '/api/Library/Issues',
      icon: Icons.menu_book_rounded,
      primaryField: 'bookTitle',
      secondaryFields: ['studentName', 'dueDate', 'status'],
    ),
    CrudModuleConfig(
      title: 'Bus Boarding',
      endpoint: '/api/Transport/Rfid/Logs',
      icon: Icons.nfc_rounded,
      primaryField: 'studentName',
      secondaryFields: ['rfidTag', 'scanType', 'scanTime'],
    ),
    CrudModuleConfig(
      title: 'School Events',
      endpoint: '/api/SchoolEventsAwards/GetEvents',
      icon: Icons.celebration_rounded,
      primaryField: 'eventName',
      secondaryFields: ['eventDate', 'venue', 'status'],
    ),
    CrudModuleConfig(
      title: 'Certificates',
      endpoint: '/api/DigitalCertificateVault/GetAll',
      icon: Icons.workspace_premium_rounded,
      primaryField: 'certificateType',
      secondaryFields: ['studentName', 'issuedDate', 'status'],
    ),
  ];

  void _openModule(int index) {
    final mod = _modules[index];
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => Scaffold(
          appBar: AppBar(title: Text(mod.title)),
          body: ApiListView.fromConfig(mod, color: widget.brandColor),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final brandColor = widget.brandColor;
    return RoleShell(
      title: 'SchoolSaaS Parent',
      brandColor: brandColor,
      onLogout: () => context.go('/login'),
      tabs: [
        RoleShellTab(
          label: 'Home',
          icon: Icons.dashboard_rounded,
          page: AppDashboardScreen(brandColor: brandColor, onOpenModule: _openModule),
        ),
        ..._modules.take(3).map(
              (m) => RoleShellTab(
                label: m.title,
                icon: m.icon,
                page: ApiListView.fromConfig(m, color: brandColor),
              ),
            ),
      ],
    );
  }
}
