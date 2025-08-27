class ListOrder{
  late final String? command;
  late final String? Bin;
  late final String? Transfer_Order;
  late final String? date ;

  ListOrder({String? Transfer_Order, String? date,String? Bin,String? command}){
      this.command =command;
      this.Bin = Bin;
      this.Transfer_Order =Transfer_Order;
      this.date = date;
  }
  factory ListOrder.fromJson(Map<String, dynamic> jsons){
    return ListOrder(
        Transfer_Order: jsons['Transfer_Order'],
       date: jsons['date'],
        Bin: jsons['Bin']
    );
  }
  @override
  String toString() {
    return "(Transfer_Order:${this.Transfer_Order},date:${this.date},Bin:${this.Bin},commamd:${this.command})";
  }
  bool isNotEmpty() {
    return  [this.Transfer_Order, this.date , this.Bin].isNotEmpty;
  }

   AddCommand({required String path,required String command}){
    return ListOrder(
        Transfer_Order:this.Transfer_Order,
        date: this.date,
        Bin: path,
        command: command
    );
  }
}
// setDateTime(String time){
//   return CreateMission(
//     id: this.id,
//     command: this.command,
//     position:this.position,
//     path:this.path,
//     payload:this.payload,
//     status:this.status,
//     vehicle_assign:this.vehicle_assign,
//     zone:this.zone,
//     posted_at: time,
//   );