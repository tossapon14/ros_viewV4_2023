
import '../String.dart';
import '../Time.dart';
import '../UInt32.dart';

class StdMsgsHeader {
  final RosUint32 _seq = RosUint32();
  final RosTime stamp = RosTime();
  final RosString _frame_id = RosString();

  int get seq => _seq.val;

  String get frame_id => _frame_id.val;
  set frame_id(String value) {
    _frame_id.val = value;
  }

  StdMsgsHeader();
}
