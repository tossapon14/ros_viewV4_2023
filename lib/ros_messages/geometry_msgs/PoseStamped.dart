import 'package:ros_view/ros_messages/std_msgs/Header.dart';
import 'Pose.dart';

class PoseStamped {
  final header = StdMsgsHeader();
  final pose = GeometryMsgsPose();
  PoseStamped();
  // PoseStamped({double? linear, double? angular})
  // {
  //   this.header.frame_id = "/odom";
  //   this.pose.position.x = linear??0.0;
  //   this.pose.position.y;
  //   this.pose.position.z;
  //   this.pose.orientation.x;
  //   this.pose.orientation.y;
  //   this.pose.orientation.z = angular??0.0;
  //   this.pose.orientation.w;
  // }
  //
  // fromLoaddata(Map msgs){
  //   return PoseStamped(
  //       linear:msgs['linear'],
  //       angular:msgs['angular']
  //   );
  // }
}
