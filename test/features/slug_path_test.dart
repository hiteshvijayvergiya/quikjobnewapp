import 'package:flutter_test/flutter_test.dart';
import 'package:quikjob/features/ads/ads_repository.dart';

import '../helpers.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('a slug from a deep link cannot reach another API path', () async {
    final seen = <String>[];
    final api = fakeApi({});
    final container = await testContainer((req) {
      seen.add(req.url.path);
      return api(req);
    });
    addTearDown(container.dispose);
    await expectLater(container.read(adsRepositoryProvider).detail('../me/profile'), throwsA(anything));
    expect(seen.last, '/v1/listings/..%2Fme%2Fprofile');
  });
}
