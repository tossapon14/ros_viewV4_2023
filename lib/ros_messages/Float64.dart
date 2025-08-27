class RosFloat64  {
  late double val;
  RosFloat64():val= 0.0;

  double get data => val;
  set data(var value){
    this.val = value;
  }

  @override
  String toString() {
    return val.toString();
  }
}