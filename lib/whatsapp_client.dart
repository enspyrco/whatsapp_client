/// A WhatsApp client of the multi-device protocol, which links to a phone
/// as one of its devices. The waE2E message protobufs a [ReceivedMessage]
/// carries are in `package:whatsapp_client/wa_e2e.dart`, best imported with
/// a prefix.
library;

export 'src/binary/binary_node_codec.dart'
    show
        BinaryNodeFormatException,
        decodeBinaryNode,
        encodeBinaryNode,
        maxNodeDepth;
export 'src/binary/jid.dart';
export 'src/binary/node.dart';
export 'src/client/client.dart';
export 'src/client/group_member_stanzas.dart'
    show GroupAddressing, GroupMember, GroupMembers;
export 'src/client/incoming_message.dart'
    show
        EncryptedPart,
        EncryptionKind,
        IncomingMessage,
        MessageStanza,
        UnavailableKind;
export 'src/client/incoming_receipt.dart';
export 'src/client/message_ids.dart' show MessageId;
export 'src/client/received_message.dart';
export 'src/client/user_sync_stanzas.dart' show UserSyncEntry, UserSyncLookup;
export 'src/connection/connection.dart'
    show
        ConnectionClosed,
        ConnectionEnd,
        DeviceRemovedEnd,
        PingsUnansweredEnd,
        SendFailedEnd,
        SocketClosedEnd,
        SocketFailedEnd,
        StreamErrorEnd,
        StreamReplacedEnd,
        UnreadableFrameEnd,
        withoutPort;
export 'src/connection/info_queries.dart'
    show InfoQueryError, InfoQueryTimedOut, InfoQueryUnanswered;
export 'src/pairing/account.dart' show Account;
export 'src/pairing/device_credentials.dart'
    show CredentialsFile, DeviceCredentials;
export 'src/pairing/device_pairing.dart'
    show
        DeviceLinked,
        FirstLoginRejected,
        PairingConnectionLost,
        PairingEvent,
        PairingFailed,
        PairingRefusedHere,
        QrCodeReady,
        QrCodesExpired,
        linkDevice;
export 'src/pairing/pairing_stanzas.dart'
    show IqId, LoginRefusalReason, LoginRejected, PairingRefusal;
export 'src/registration/registration.dart'
    show DeviceKeys, linkedDeviceName, whatsAppWebVersion;
export 'src/signal/own_sender_key_files.dart' show OwnSenderKeyStore;
export 'src/signal/sender_key_files.dart' show SenderKeyName, SenderKeyStore;
export 'src/signal/signal_session_files.dart' show SignalSessionStore;
export 'src/storage/device_folder.dart' show DeviceFolder;
