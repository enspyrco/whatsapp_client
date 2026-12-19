// What a package depending on whatsapp_client can build from the public
// library alone, without reaching into lib/src/.
import 'package:test/test.dart';
import 'package:whatsapp_client/whatsapp_client.dart';

void main() {
  test('a query failure can be built from the public library, as a '
      "dependent's test needs", () {
    const id = IqId('87.97-4');
    expect(const InfoQueryTimedOut(id).id, id);
    expect(const InfoQueryUnanswered(id).id, id);
  });
}
