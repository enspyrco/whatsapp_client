/// A WhatsApp linked device: a client of the multi-device protocol.
library;

export 'src/binary/binary_node_codec.dart'
    show BinaryNodeFormatException, decodeBinaryNode, encodeBinaryNode;
export 'src/binary/jid.dart';
export 'src/binary/node.dart';
