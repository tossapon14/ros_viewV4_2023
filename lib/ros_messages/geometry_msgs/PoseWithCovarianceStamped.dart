import 'package:ros_view/ros_messages/geometry_msgs/PoseWithCovariance.dart';
import 'package:ros_view/ros_messages/std_msgs/Header.dart';
class PoseWithCovarianceStamped {
  var header = StdMsgsHeader();
  var pose = PoseWithCovariance();

  PoseWithCovarianceStamped();
}
