import 'dart:typed_data';

class RosFloat64List {
  late Float64List list;
  late int _fixedLength;
  RosFloat64List({int? fixedLength}){
      _fixedLength = fixedLength??0;
       list = Float64List(_fixedLength);}
  Float64List get data => list ;
  @override
  toString(){
  return list.toString();
  }
}
