import 'dart:typed_data';
import "Float32List.dart";
class RosLaserScan {
  late RosFloat32List _list ;
  double _angle_min =0.0;
  double _angle_increment =0.0;
  RosLaserScan();
  set ranges(List<dynamic> data){
          _list = RosFloat32List(list: data);
  }
  List<dynamic> get ranges => _list.data;
  double get angle_min =>_angle_min;
  set angle_min(double val){
    _angle_min = val;
  }
  double get angle_increment =>_angle_increment;
  set angle_increment(double val){
    _angle_increment = val;
  }
  @override
  toString(){
    return _list.toString();
  }
}