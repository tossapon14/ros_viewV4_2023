
import 'package:ros_view/ros_messages/geometry_msgs/PoseWithCovariance.dart';
import 'package:ros_view/ros_messages/geometry_msgs/TwistWithCovariance.dart';
import 'package:ros_view/ros_messages/std_msgs/Header.dart';

import '../String.dart';

class NavMsgsOdometry {
  final header = StdMsgsHeader();
  final pose = PoseWithCovariance();
  final twist = GeometryMsgsTwistWithCovariance();

  NavMsgsOdometry();
}
