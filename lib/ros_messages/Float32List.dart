class RosFloat32List {
  List list=[];
  RosFloat32List({required this.list});
  List<dynamic> get data => list ;
  @override
  toString(){
  return list.toString();
  }
}
