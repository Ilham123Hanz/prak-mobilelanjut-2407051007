
import 'package:flutter_test/flutter_test.dart';
import 'package:prakmola_ilham/helper.dart';

void main() {
  group('Pengujian Fungsi formatSalam', () {

    test('Nama normal menghasilkan teks sapaan', () {
      final hasil = formatSalam('Ilham');

      expect(hasil, 'Halo, Ilham');
    });

    test('Nama kosong menghasilkan ArgumentError', () {
      expect(
        () => formatSalam(''),
        throwsArgumentError,
      );
    });

  });
}
