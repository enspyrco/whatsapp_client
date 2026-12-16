// The iq that asks the server who is in a group, and how the group
// addresses them. Read from and written to binary nodes here and nowhere
// else. Ported from whatsmeow c9d56b9 group.go (getGroupInfo,
// parseGroupNode, parseParticipant).
import '../binary/jid.dart';
import '../binary/node.dart';
import 'user_sync_stanzas.dart';

/// Which of a member's two addresses a group's stanzas use: whatsmeow's
/// AddressingMode.
enum GroupAddressing { phoneNumber, lid }

/// One person in a group.
typedef GroupMember = ({
  /// The address the group lists them under: a LID in a
  /// [GroupAddressing.lid] group, else a phone number.
  UserAtServerJid user,

  /// Their LID, or null when the group lists a phone number and the
  /// server named no LID for it.
  UserAtServerJid? lid,
});

/// Who is in a group, this account included.
typedef GroupMembers = ({
  GroupAddressing addressing,
  List<GroupMember> members,
});

/// The children of the iq, sent to the group itself, asking about it.
List<Node> groupMembersRequest() => [
  Node('query', attributes: const {'request': TextValue('interactive')}),
];

/// The members in the reply to a [groupMembersRequest], or null when it has
/// no `<group>`. A participant that is neither a phone number nor a LID is
/// left out.
GroupMembers? groupMembersOf(Node reply) {
  final group = reply.child('group');
  if (group == null) return null;
  return (
    // whatsmeow addresses by phone number in any other mode, and in none.
    addressing: group.attributes['addressing_mode'] == const TextValue('lid')
        ? GroupAddressing.lid
        : GroupAddressing.phoneNumber,
    members: [
      for (final child in group.children)
        // wire-ok: the child tag, read where the reply is parsed
        if (child.tag == 'participant')
          if (userIn(child.attributes['jid']) case final user?)
            (
              user: user,
              lid: user.server == JidServer.lid
                  ? user
                  : lidIn(child.attributes['lid']),
            ),
    ],
  );
}
