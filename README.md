# SchoolSaaS Parent

Child attendance, fees, results, chat & live transport

- **Package**: `school_saas_parent`
- **Allowed Roles**: `parent`
- **Shared Core**: `../packages/school_core`
- **Backend API**: `SchoolWeb_Api` (configured via `.env` → `API_BASE_URL`)

## Included Modules
- **Child Attendance** — Daily & monthly summary (`ApiEndpoints.studentAttendance`)
- **Fee Payment** — Fee status & receipts (`ApiEndpoints.feeSummary`)
- **Exam Results** — Report cards & grades (`ApiEndpoints.examResults`)
- **Teacher Chat** — Notices & communication (`ApiEndpoints.parentNotices`)
- **Notifications** — Alerts & circulars (`ApiEndpoints.parentNotifications`)
- **Transport** — Live bus route tracking (`ApiEndpoints.transportRouteDetails`)

## Run Commands
```bash
flutter create --platforms=android,ios .
flutter pub get
flutter run
```
