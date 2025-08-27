import 'dart:typed_data';

import '../Float64List.dart';
import '../String.dart';
import 'Twist.dart';

class GeometryMsgsTwistWithCovariance{
  final twist = GeometryMsgsTwist();
  final _covariance = RosFloat64List(fixedLength: 36);
  Float64List get covariance => _covariance.list;

  GeometryMsgsTwistWithCovariance();
}
