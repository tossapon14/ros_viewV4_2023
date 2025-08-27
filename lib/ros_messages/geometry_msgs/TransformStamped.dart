
import 'package:ros_view/ros_messages/std_msgs/Header.dart';

import '../String.dart';
import 'Transform.dart';
class GeometryMsgsTransformStamped {
  final StdMsgsHeader header = StdMsgsHeader();
  final RosString _child_frame_id = RosString();
  final GeometryMsgsTransform transform = GeometryMsgsTransform();

  String get child_frame_id => _child_frame_id.data;
  set child_frame_id(value) {
    _child_frame_id.val = value;
  }

  GeometryMsgsTransformStamped();
}
