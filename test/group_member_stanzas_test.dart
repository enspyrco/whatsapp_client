// Reads group info replies whatsmeow c9d56b9 marshalled, and checks the
// addressing and members against what whatsmeow's own parseGroupNode made
// of the same bytes. The vectors come from
// test/whatsmeow_oracle/group_member_vectors_test.go, run as its header
// says.
import 'dart:io';
import 'dart:typed_data';

import 'package:checked_json/checked_json.dart';
import 'package:whatsapp_client/whatsapp_client.dart';
import 'package:whatsapp_client/src/client/group_member_stanzas.dart';
import 'package:test/test.dart';

Uint8List _hex(String text) => Uint8List.fromList([
  for (var i = 0; i < text.length; i += 2)
    int.parse(text.substring(i, i + 2), radix: 16),
]);

/// A reply holding one group addressed by LID, with [participants].
Node _reply(List<Node> participants) => Node(
  'iq',
  content: ChildrenContent([
    Node(
      'group',
      attributes: const {'addressing_mode': TextValue('lid')},
      content: ChildrenContent(participants),
    ),
  ]),
);

Node _participant(Jid jid) =>
    Node('participant', attributes: {'jid': JidValue(jid)});

void main() {
  final vectors = JsonObject.decode(
    File('test/support/group_member_vectors.json').readAsStringSync(),
  );
  for (final vector in vectors.objects('groups')) {
    test('reads what whatsmeow reads: ${vector.string('name')}', () {
      final group = groupMembersOf(
        decodeBinaryNode(_hex(vector.string('reply'))),
      )!;
      expect(group.addressing, switch (vector.string('addressingMode')) {
        'lid' => GroupAddressing.lid,
        _ => GroupAddressing.phoneNumber,
      });
      expect(
        [
          for (final member in group.members)
            ('${member.user}', '${member.lid ?? ''}'),
        ],
        [
          for (final member in vector.objects('members'))
            (member.string('jid'), member.string('lid')),
        ],
      );
    });
  }

  test('a member written as their device 0 is the same person', () {
    final group = groupMembersOf(
      _reply([_participant(DeviceJid('123456789012345', JidDomain.lid, 0))]),
    )!;
    expect(
      group.members.single.user,
      const UserAtServerJid('123456789012345', JidServer.lid),
    );
  });

  test('a participant that is not a person, or a child that is not a '
      'participant, is left out', () {
    const person = UserAtServerJid('123456789012345', JidServer.lid);
    final group = groupMembersOf(
      _reply([
        _participant(const UserAtServerJid('13135550002', JidServer.bot)),
        Node('participant'),
        Node(
          'membership_request',
          attributes: const {
            'jid': JidValue(UserAtServerJid('100000000000009', JidServer.lid)),
          },
        ),
        _participant(person),
      ]),
    )!;
    expect(group.members.map((m) => m.user), [person]);
  });

  test('a reply with no group is not a member list', () {
    expect(groupMembersOf(Node('iq')), isNull);
  });
}
