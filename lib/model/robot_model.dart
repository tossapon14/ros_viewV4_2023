class Robotmodel {
  final int? assign_mission;
  final int? battery;
  final int? id;
  final String? ip_address;
  final String? location;
  final String? name;
  final String? node;
  final int? state;
  final String? zone;
  final String? action;
  Robotmodel(
      {
      this.assign_mission,
      this.battery,
      this.id,
      this.ip_address,
      this.location,
      this.name,
      this.node,
      this.state,
      this.zone,
      this.action
      });
  factory Robotmodel.fromJson(Map<String, dynamic> json) {
    return Robotmodel(
        assign_mission: json['assign_mission'] ,
        battery: json['battery'] ,
        id: json['id'] ,
        ip_address: json['ip_address'],
        location: json['location'],
        name: json['name'],
        node: json['node'],
        state: json['state'] ,
        zone: json['zone'],
        action: json['action']);
  }
  @override
  toString(){
    return "assign_mission: ${this.assign_mission} ,battery:${this.battery} ,id: ${this.id} ,ip_address: ${this.ip_address},location: ${this.location},name: ${this.name},node: ${this.node},state: ${this.state} ,zone: ${this.zone},action: ${this.action})";
  }
}
