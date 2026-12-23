import '../models/call_stats.dart';

/// Which calls the home page tabs show.
enum CallDirection { overall, outbound, inbound }

/// Demo data for each date filter.
class CallService {
  static const periods = ['Today', "Y'Day", 'Last 7 Days', 'Last 30 Days'];

  CallStats statsFor(String period, [CallDirection direction = CallDirection.overall]) {
    // (overall, inbound only). Outbound is the difference.
    final (all, incoming) = switch (period) {
      "Y'Day" => (
      const CallStats(connected: 1, outbound: 1, talkSeconds: 8),
      const CallStats(),
      ),
      'Last 7 Days' => (
      const CallStats(connected: 12, notConnected: 5, personal: 1,
          outbound: 14, inbound: 4, talkSeconds: 940),
      const CallStats(connected: 3, notConnected: 1, inbound: 4, talkSeconds: 210),
      ),
      'Last 30 Days' => (
      const CallStats(connected: 48, notConnected: 19, personal: 3,
          outbound: 55, inbound: 15, talkSeconds: 4320),
      const CallStats(connected: 11, notConnected: 3, personal: 1,
          inbound: 15, talkSeconds: 990),
      ),
      _ => (const CallStats(), const CallStats()),
    };
    return switch (direction) {
      CallDirection.overall => all,
      CallDirection.inbound => incoming,
      CallDirection.outbound => CallStats(
        connected: all.connected - incoming.connected,
        notConnected: all.notConnected - incoming.notConnected,
        personal: all.personal - incoming.personal,
        outbound: all.outbound,
        talkSeconds: all.talkSeconds - incoming.talkSeconds,
      ),
    };
  }
}