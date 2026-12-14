/// A WhatsApp client of the multi-device protocol, which links to a phone
/// as one of its devices.
library;

export 'src/binary/binary_node_codec.dart'
    show
        BinaryNodeFormatException,
        decodeBinaryNode,
        encodeBinaryNode,
        maxNodeDepth;
export 'src/binary/jid.dart';
export 'src/binary/node.dart';
