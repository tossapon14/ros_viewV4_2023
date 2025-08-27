import 'dart:typed_data';

class RosInt8List {
  late Int8List? list;
  RosInt8List();
  Int8List get data => list! ;
  set data(var value){
    list = value;
  }
  @override
  toString(){
    return list.toString();
  }
}
