class CreateMission{
  late int? id;
  late String? command;
  late String?position;
  late String? path;
  late String? payload;
  late int? status;
  late String? vehicle_assign;
  late String? zone;
  late String? posted_at;
  late String? state;
  CreateMission({
    this.id,
    this.command,
    this.position,
    this.path,
    this.payload,
    this.status,
    this.vehicle_assign,
    this.zone,
    this.posted_at,
    this.state
});
  factory CreateMission.fromJson(Map<String, dynamic> json){
    return CreateMission(
        id:json["id"] as int,
        command: json["command"] as String,
        position:json["position"] as String,
        path:json["path"] as String,
        payload:json["payload"] as String,
        status:json["status"] as int,
        vehicle_assign:json["vehicle_assign"] as String,
        zone:json["zone"] as String,
        posted_at:json["posted_at"] as String
    );
  }
  @override
  String toString() {
    return "(id:${this.id},command:${this.command},position:${this.position},path:${this.path},"
        "payload:${this.payload},status:${this.status},vehicle_assign:${this.vehicle_assign},"
        "zone:${this.zone},posted_at:${this.posted_at},state:${this.state})";
  }

}