
import 'package:ros_view/ros_messages/Time.dart';
import 'package:ros_view/ros_messages/geometry_msgs/Pose.dart';

import '../Float32.dart';
import '../UInt32.dart';

class NavMsgsMapMetaData {
  var map_load_time = RosTime();
  final _resolution = RosFloat32();
  final _width = RosUint32();
  final _height = RosUint32();
  var origin = GeometryMsgsPose();

  double get resolution => _resolution.val;
  set resolution(double val) => _resolution.val = val;

  int get width => _width.val;
  set width(int val) => _width.val = val;

  int get height => _height.val;
  set height(int val) => _height.val = val;

  NavMsgsMapMetaData();
}
