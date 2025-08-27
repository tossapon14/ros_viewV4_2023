import 'dart:typed_data';
import 'package:ros_view/ros_messages/std_msgs/Header.dart';

import '../Int8List.dart';
import 'MapMetaData.dart';

class NavMsgsOccupancyGrid {
  late var header = StdMsgsHeader();
  late var info = NavMsgsMapMetaData();
  late var arraydata = RosInt8List();
  bool checkhaveData = false;

  Int8List get data => arraydata.data;

  set data(Int8List list) => arraydata.data = list;

  NavMsgsOccupancyGrid();

  @override
  String toString() {
    return "array map${this.arraydata}";
  }
}
