import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:larp_offline_android/services/store/device_reminder_adapter.dart';
import 'package:larp_offline_android/services/store/larp_store.dart';
import 'package:larp_offline_android/services/store/reminder_decisions.dart';
import 'package:larp_offline_android/utils/l10n_extensions.dart';

/// Reminder consent is explicit. The card shows the exact source and scheduled
/// instant before the user can approve, edit, or decline.
class ReminderReviewCard extends StatefulWidget {
  const ReminderReviewCard({
    super.key,
    required this.proposal,
    required this.store,
    required this.adapter,
    required this.now,
    this.allowTestClock = false,
  });

  final ProposalData proposal;
  final LarpStore store;
  final DeviceReminderAdapter adapter;
  final int Function() now;
  final bool allowTestClock;

  @override
  State<ReminderReviewCard> createState() => _ReminderReviewCardState();
}

class _ReminderReviewCardState extends State<ReminderReviewCard> {
  late final Map<String, dynamic> _payload = jsonDecode(widget.proposal.payload) as Map<String, dynamic>;
  late DateTime _due = DateTime.fromMillisecondsSinceEpoch(_payload['suggested_at_utc_ms'] as int);
  bool _busy = false;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(_payload['title'] as String, style: Theme.of(context).textTheme.titleMedium),
            Text(_payload['action'] as String),
            const SizedBox(height: 8),
            Text(_payload['quote'] as String, style: const TextStyle(fontStyle: FontStyle.italic)),
            const SizedBox(height: 8),
            Text('${MaterialLocalizations.of(context).formatFullDate(_due)} · '
                '${MaterialLocalizations.of(context).formatTimeOfDay(TimeOfDay.fromDateTime(_due))} ${_due.timeZoneName}'),
            Wrap(
              spacing: 8,
              children: [
                TextButton(onPressed: _busy ? null : _editTime, child: Text(l10n.edit)),
                TextButton(onPressed: _busy ? null : () => _decide(false), child: Text(l10n.reviewReject)),
                FilledButton(onPressed: _busy ? null : () => _decide(true), child: Text(l10n.reviewAccept)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _editTime() async {
    final now = DateTime.fromMillisecondsSinceEpoch(widget.now());
    final initial = _due.isBefore(now) ? now : _due;
    final date = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: now,
      lastDate: DateTime(now.year + 1, now.month, now.day),
    );
    if (!mounted || date == null) return;
    final time = await showTimePicker(context: context, initialTime: TimeOfDay.fromDateTime(initial));
    if (!mounted || time == null) return;
    final edited = DateTime(date.year, date.month, date.day, time.hour, time.minute);
    final utcWall = DateTime.utc(date.year, date.month, date.day, time.hour, time.minute);
    final offsets = {
      edited.subtract(const Duration(days: 1)).timeZoneOffset,
      edited.timeZoneOffset,
      edited.add(const Duration(days: 1)).timeZoneOffset,
    };
    final validOffsets = offsets.where((offset) => utcWall.subtract(offset).toLocal().timeZoneOffset == offset);
    if (validOffsets.length != 1 || edited.millisecondsSinceEpoch <= widget.now()) {
      _feedback(context.l10n.reviewQuestionOutOfDate);
      return;
    }
    setState(() => _due = edited);
  }

  Future<void> _decide(bool approve) async {
    setState(() => _busy = true);
    final l10n = context.l10n;
    final messenger = ScaffoldMessenger.of(context);
    final store = widget.store;
    final adapter = widget.adapter;
    var saved = false;
    try {
      final zone = approve ? await adapter.captureZone() : null;
      if (!mounted) return;
      final result = await ReminderDecisions(store, allowTestClock: widget.allowTestClock).decide(
        proposalId: widget.proposal.id,
        reviewedRevision: _payload['evidence_revision'] as int,
        nowMs: widget.now(),
        approvedAtMs: approve ? _due.millisecondsSinceEpoch : null,
        approvedZone: zone,
      );
      saved = true;
      final effect = result.effect;
      if (effect == null) {
        if (messenger.mounted) messenger.showSnackBar(SnackBar(content: Text(l10n.saved)));
        return;
      }
      await adapter.reconcile();
      // The Android connection writes directly to SQLite. Query again after reconciliation.
      final current = await (store.select(store.effect)..where((e) => e.id.equals(effect.id))).getSingleOrNull();
      if (!messenger.mounted) return;
      final message = switch (current?.status) {
        'scheduled' => l10n.dreamReportScheduled,
        'notified' => l10n.done,
        'failed' || 'missed' => l10n.reviewQuestionOutOfDate,
        _ => l10n.statusPending,
      };
      messenger.showSnackBar(SnackBar(
        content: Text(message),
        action: current?.status == 'approved'
            ? SnackBarAction(
                label: l10n.permissions,
                onPressed: () async {
                  try {
                    await adapter.openPermissions();
                  } catch (_) {
                    if (messenger.mounted) messenger.showSnackBar(SnackBar(content: Text(l10n.somethingWentWrong)));
                  }
                },
              )
            : null,
      ));
    } catch (_) {
      if (messenger.mounted) {
        messenger.showSnackBar(SnackBar(content: Text(saved ? l10n.statusPending : l10n.reviewQuestionOutOfDate)));
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  void _feedback(String message) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
}
