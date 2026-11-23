import 'dart:typed_data';

import 'jid.dart';

/// One element of WhatsApp's binary XML: a tag, ordered attributes, and
/// optional content.
///
/// Tags and attribute names stay strings: this is the wire layer, and the
/// stanza types built on it give them meaning.
final class Node {
  Node._(this.tag, this.attributes, this.content);

  /// [attributes] keep the order given; the encoder writes them in it.
  factory Node(
    String tag, {
    Map<String, NodeValue> attributes = const {},
    NodeContent? content,
  }) {
    if (tag.isEmpty) throw ArgumentError.value(tag, 'tag', 'is empty');
    // The list holding tag, attribute pairs and content has a 16-bit length.
    if (2 * attributes.length + 2 > 0xffff) {
      throw ArgumentError.value(attributes.length, 'attributes', 'too many');
    }
    return Node._(tag, Map.unmodifiable(attributes), content);
  }

  final String tag;
  final Map<String, NodeValue> attributes;

  /// Null when the node has no content.
  final NodeContent? content;

  /// The child nodes, or none when the content is not children.
  List<Node> get children => switch (content) {
    ChildrenContent(:final children) => children,
    BytesContent() || ValueContent() || null => const [],
  };

  /// The first child tagged [tag], or null.
  Node? child(String tag) {
    for (final child in children) {
      if (child.tag == tag) return child;
    }
    return null;
  }

  @override
  bool operator ==(Object other) =>
      other is Node &&
      other.tag == tag &&
      _sameEntriesInOrder(other.attributes, attributes) &&
      other.content == content;

  @override
  int get hashCode => Object.hash(
    tag,
    Object.hashAll([
      for (final e in attributes.entries) ...[e.key, e.value],
    ]),
    content,
  );

  @override
  String toString() {
    final attrs = [for (final e in attributes.entries) ' ${e.key}="${e.value}"']
        .join();
    final c = content;
    return c == null ? '<$tag$attrs/>' : '<$tag$attrs>$c</$tag>';
  }
}

/// An attribute value, or a node's content when it is a single value.
sealed class NodeValue {
  const NodeValue();
}

/// Text, written as a token, packed digits, packed hex or raw UTF-8,
/// whichever is shortest. Text is never read as a JID, even with an `@`.
final class TextValue extends NodeValue {
  const TextValue(this.text);

  final String text;

  @override
  bool operator ==(Object other) => other is TextValue && other.text == text;

  @override
  int get hashCode => text.hashCode;

  @override
  String toString() => text;
}

final class JidValue extends NodeValue {
  const JidValue(this.jid);

  final Jid jid;

  @override
  bool operator ==(Object other) => other is JidValue && other.jid == jid;

  @override
  int get hashCode => jid.hashCode;

  @override
  String toString() => '$jid';
}

/// What a node holds after its attributes.
sealed class NodeContent {
  const NodeContent();
}

/// Opaque bytes: a protobuf, ciphertext, a key.
final class BytesContent extends NodeContent {
  BytesContent(List<int> bytes) : bytes = Uint8List.fromList(bytes);

  final Uint8List bytes;

  @override
  bool operator ==(Object other) =>
      other is BytesContent && _sameBytes(other.bytes, bytes);

  @override
  int get hashCode => Object.hashAll(bytes);

  @override
  String toString() => '[${bytes.length} bytes]';
}

/// Child nodes. An empty list is written as LIST_EMPTY, which is not the
/// same bytes as no content.
final class ChildrenContent extends NodeContent {
  ChildrenContent._(this.children);

  factory ChildrenContent(List<Node> children) {
    if (children.length > 0xffff) {
      throw ArgumentError.value(children.length, 'children', 'too many');
    }
    return ChildrenContent._(List.unmodifiable(children));
  }

  final List<Node> children;

  @override
  bool operator ==(Object other) {
    if (other is! ChildrenContent) return false;
    if (other.children.length != children.length) return false;
    for (var i = 0; i < children.length; i++) {
      if (other.children[i] != children[i]) return false;
    }
    return true;
  }

  @override
  int get hashCode => Object.hashAll(children);

  @override
  String toString() => children.join();
}

/// A single value as content. Raw text decodes back as [BytesContent],
/// since on the wire raw text and bytes are the same thing.
final class ValueContent extends NodeContent {
  const ValueContent(this.value);

  final NodeValue value;

  @override
  bool operator ==(Object other) =>
      other is ValueContent && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => '$value';
}

bool _sameEntriesInOrder(Map<String, NodeValue> a, Map<String, NodeValue> b) {
  if (a.length != b.length) return false;
  final ai = a.entries.iterator;
  final bi = b.entries.iterator;
  while (ai.moveNext() && bi.moveNext()) {
    if (ai.current.key != bi.current.key) return false;
    if (ai.current.value != bi.current.value) return false;
  }
  return true;
}

bool _sameBytes(Uint8List a, Uint8List b) {
  if (a.length != b.length) return false;
  for (var i = 0; i < a.length; i++) {
    if (a[i] != b[i]) return false;
  }
  return true;
}
