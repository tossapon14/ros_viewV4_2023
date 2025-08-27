import 'dart:typed_data';

class RosTime  {
  int? sec =0;
  int? nsec =0;

  RosTime({this.sec,this.nsec});

  @override
  int fromBytes(Uint8List bytes, {int offset = 0}) {
    this.sec = ByteData.view(bytes.buffer).getInt32(offset, Endian.little);
    this.nsec = ByteData.view(bytes.buffer).getInt32(offset + 4, Endian.little);
    return 8;
  }

  @override
  List<int> toBytes() {
    var bytes = Uint8List(8);
    ByteData.view(bytes.buffer).setUint32(0, this.sec!, Endian.little);
    ByteData.view(bytes.buffer).setUint32(4, this.nsec!, Endian.little);
    return bytes;
  }

  @override
  String toString() {
    return '$sec:$nsec';
  }
}
