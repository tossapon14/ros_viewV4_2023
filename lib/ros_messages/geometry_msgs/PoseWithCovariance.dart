
import 'package:ros_view/ros_messages/geometry_msgs/Pose.dart';
import '../Float64List.dart';

class PoseWithCovariance{
  var pose = GeometryMsgsPose();
  var covariance = RosFloat64List(fixedLength: 36);
}
