
import '../Float64.dart';

class GeometryMsgsVector3 {
  final RosFloat64 _x = RosFloat64();
  final RosFloat64 _y = RosFloat64();
  final RosFloat64 _z = RosFloat64();

  double get x => _x.val;
  set x(double value) {
    _x.data = value;
  }

  double get y => _y.val;
  set y(double value) {
    _y.data = value;
  }

  double get z => _z.val;
  set z(double value) {
    _z.data = value;
  }

  GeometryMsgsVector3();
}
