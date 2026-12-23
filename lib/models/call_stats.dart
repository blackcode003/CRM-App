class CallStats {
  final int connected, notConnected, personal, outbound, inbound, talkSeconds;
  const CallStats({
    this.connected = 0,
    this.notConnected = 0,
    this.personal = 0,
    this.outbound = 0,
    this.inbound = 0,
    this.talkSeconds = 0,
  });
  int get total => outbound + inbound;
  int get average => connected == 0 ? 0 : talkSeconds ~/ connected;
  int percent(int n) => total == 0 ? 0 : (n * 100 / total).round();
}
