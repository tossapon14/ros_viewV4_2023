import 'package:ros_view/ros_messages/Float64.dart';

class GeometryMsgsPoint {
  final RosFloat64 _x = RosFloat64();
  final RosFloat64 _y = RosFloat64();
  final RosFloat64 _z = RosFloat64();

  double get x => _x.data;
  set x(double value) {
    _x.data = value;
  }

  double get y => _y.data;
  set y(double value) {
    _y.data = value;
  }

  double get z => _z.data;
  set z(double value) {
    _z.data = value;
  }

  GeometryMsgsPoint();
}
