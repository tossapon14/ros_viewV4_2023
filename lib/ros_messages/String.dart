class RosString  {
 String val;

  RosString():
    val = '';

  String get data =>val;

  @override
  String toString() {
    return val;
  }
}
