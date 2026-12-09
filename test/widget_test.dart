import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pm_tugas_05_4243550002/main.dart';

void main() {
  testWidgets('Menekan tombol favorit mengubah ikon dan menampilkan SnackBar',
      (tester) async {
    // Layar uji diperbesar supaya seluruh isi halaman terbangun.
    tester.view.physicalSize = const Size(800, 3000);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MenuUmkmApp());

    expect(find.byIcon(Icons.favorite_border), findsNWidgets(5));
    expect(find.byIcon(Icons.favorite), findsNothing);

    await tester.tap(find.byIcon(Icons.favorite_border).first);
    await tester.pump();

    expect(find.byIcon(Icons.favorite), findsOneWidget);
    expect(find.byIcon(Icons.favorite_border), findsNWidgets(4));
    expect(find.text('Mie Gomak ditambahkan ke favorit'), findsOneWidget);
  });
}