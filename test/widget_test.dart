import 'package:flutter_test/flutter_test.dart';
import 'package:it_audittrack/main.dart';

void main() {
  testWidgets('Aplikasi berjalan tanpa error', (WidgetTester tester) async {
    // Memanggil kelas utama aplikasi kita yang baru
    await tester.pumpWidget(const ITAuditTrackApp());
  });
}