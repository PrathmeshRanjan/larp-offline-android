import 'dart:convert';

/// The one structure the local model returns per episode. Every list is bounded, because a
/// grammar-constrained model has no other limit on how much of the context window it spends on
/// its own output. The Kotlin side must enforce the same JSON schema as its grammar.
abstract final class ExtractionSchema {
  static const version = 1;

  static const maxSections = 12;
  static const maxEvents = 12;
  static const maxActionItems = 25;
  static const maxTransactions = 25;
  static const maxCommitments = 25;

  /// Proposal kinds, in the order the review screen shows them.
  static const kinds = ['transaction', 'event', 'commitment', 'action_item'];

  /// Structure list name → proposal kind.
  static const listForKind = {
    'transaction': 'transactions',
    'event': 'events',
    'commitment': 'commitments',
    'action_item': 'action_items',
  };

  static const limitForKind = {
    'transaction': maxTransactions,
    'event': maxEvents,
    'commitment': maxCommitments,
    'action_item': maxActionItems,
  };

  static final String json = jsonEncode(_schema);

  static const _schema = <String, dynamic>{
    'type': 'object',
    'properties': {
      'title': {'type': 'string'},
      'overview': {'type': 'string'},
      'emoji': {'type': 'string'},
      'category': {'type': 'string'},
      'sections': {
        'type': 'array',
        'maxItems': maxSections,
        'items': {
          'type': 'object',
          'properties': {
            'heading': {'type': 'string'},
            'body_markdown': {'type': 'string'},
          },
          'required': ['heading', 'body_markdown'],
        },
      },
      'transactions': {
        'type': 'array',
        'maxItems': maxTransactions,
        'items': {
          'type': 'object',
          'properties': {
            'amount': {'type': 'number'},
            'currency': {'type': 'string'},
            'direction': {'type': 'string', 'enum': ['paid', 'received', 'owed', 'lent']},
            'counterparty': {'type': 'string'},
            'description': {'type': 'string'},
            'when': {'type': 'string'},
            'method': {'type': 'string'},
          },
          'required': ['amount', 'direction', 'description'],
        },
      },
      'events': {
        'type': 'array',
        'maxItems': maxEvents,
        'items': {
          'type': 'object',
          'properties': {
            'title': {'type': 'string'},
            'description': {'type': 'string'},
            'start': {'type': 'string'},
            'duration': {'type': 'integer'},
            'participants': {'type': 'array', 'items': {'type': 'string'}},
          },
          'required': ['title', 'start', 'duration'],
        },
      },
      'commitments': {
        'type': 'array',
        'maxItems': maxCommitments,
        'items': {
          'type': 'object',
          'properties': {
            'description': {'type': 'string'},
            'by': {'type': 'string', 'enum': ['owner', 'other', 'unknown']},
            'counterparty': {'type': 'string'},
            'due_expression': {'type': 'string'},
          },
          'required': ['description', 'by'],
        },
      },
      'action_items': {
        'type': 'array',
        'maxItems': maxActionItems,
        'items': {
          'type': 'object',
          'properties': {
            'description': {'type': 'string'},
            'completed': {'type': 'boolean'},
          },
          'required': ['description'],
        },
      },
    },
    'required': ['title', 'overview', 'sections', 'transactions', 'events', 'commitments', 'action_items'],
  };
}
