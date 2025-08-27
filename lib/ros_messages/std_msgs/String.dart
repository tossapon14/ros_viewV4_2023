

import '../String.dart';

class StdMsgsString {
  final RosString _data = RosString();

  String get data => _data.val;
  set data(value) {
    _data.val = value;
  }

  StdMsgsString();
}
