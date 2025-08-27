
import 'Vector3.dart';

class GeometryMsgsTwist {
  final GeometryMsgsVector3 linear = GeometryMsgsVector3();
  final GeometryMsgsVector3 angular = GeometryMsgsVector3();

  GeometryMsgsTwist({Map<String,dynamic>? linear, Map<String,dynamic>? angular}){
    this.linear.x = linear?["x"]??0.0;
    this.linear.y=linear?["y"]??0.0;
    this.linear.z=linear?["Z"]??0.0;
    this.angular.x=angular?["x"]??0.0;
    this.angular.y=angular?["y"]??0.0;
    this.angular.z = angular?["z"]??0.0;
  }
  factory GeometryMsgsTwist.conversefromLoad(Map msgs) {
    return GeometryMsgsTwist(
        linear: msgs['linear'],
        angular: msgs['angular'],
    );
  }
}
