class RosFloat32  {
  late double val;
   RosFloat32():val = 0;
  double get data => val;

  @override
  String toString() {
    return val.toString();
  }
}