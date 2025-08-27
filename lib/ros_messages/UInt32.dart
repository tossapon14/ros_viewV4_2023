import 'dart:typed_data';


class RosUint32 {
  late int val;

  RosUint32():
    val = 0;

  int get data => val;

  @override
  int fromBytes(Uint8List bytes, {int offset = 0}) {
    this.val = ByteData.view(bytes.buffer).getUint32(offset, Endian.little);
    return 4;
  }

  @override
  List<int> toBytes() {
    var bytes = Uint8List(4);
    ByteData.view(bytes.buffer).setUint32(0, this.val, Endian.little);
    return bytes;
  }

  @override
  String toString() {
    return this.val.toString();
  }
}
