import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';
import 'package:http/http.dart' as http;
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:ros_view/model/config.dart';
import 'package:ros_view/providers/SettingsProvider.dart';
import 'package:ros_view/ros_messages/geometry_msgs/PoseStamped.dart';
import 'package:ros_view/ros_messages/geometry_msgs/Twist.dart';
import 'package:ros_view/ros_messages/nav_msgs/OccupancyGrid.dart';
import 'package:ros_view/ros_messages/nav_msgs/Odometry.dart';
import 'package:ros_view/ros_messages/LaserScan.dart';
import 'package:ros_view/rosmodels/Message.dart';
import 'package:ros_view/rosmodels/Waypoint.dart';
import 'package:flutter/material.dart';

import 'package:provider/provider.dart';
import 'dart:ui' as ui;

import 'package:ros_view/rosmodels/NavMsgsOccupancyGridExtension.dart';
import 'package:vector_math/vector_math.dart' show Quaternion, Vector3, radians;

class RosProvider extends ChangeNotifier {
  late String _apiPathVelocity;
  late String _apiPathMap;
  late String _apiPathOdometry;
  late String _apiPathLaser;
  late String _apiPathGoal;
  late Timer? G_Timer = null;
  bool _initial = false;

  Waypoint _activeWaypoint = Waypoint(name: '0', color: Colors.green, x: 0, y:0);
  Waypoint get activeWaypoint => _activeWaypoint;

  bool _veliocityAvailable = false;
  bool get veliocityAvailable => _veliocityAvailable;
  var _veliocity = GeometryMsgsTwist();
  GeometryMsgsTwist get veliocity => _veliocity;

  final _odometry = NavMsgsOdometry();
  NavMsgsOdometry get odometry => _odometry;
  final _laser = RosLaserScan();
  RosLaserScan get laser => _laser;

  NavMsgsOccupancyGrid _mapImage = NavMsgsOccupancyGrid();
  NavMsgsOccupancyGrid get mapImage => _mapImage;

  final velocityPublished = GeometryMsgsTwist();
  // late RosPublisher _velocityPublisher;

  final _poseStamped = PoseStamped();
  PoseStamped get poseStamped => _poseStamped;
  bool _odometryAvailable = false;
  bool get odometryAvailable => _odometryAvailable;

  bool mapImageAvailable = false;

  Future<http.Response?> fetchData(String pathurl) async {
    try {
      final response = await http.get(Uri.parse(pathurl));
      if (response.statusCode == 200) {
        return response;
      } else {
        throw Exception('Failed code is not 200.');
      }
    } catch (Exception) {
      throw ('Failed to get data.');
    }
  }

  Future initializePathAPI(BuildContext context) async {
    if (!_initial) {
      final setting = Provider.of<SettingsProvider>(context, listen: false);
      _apiPathOdometry = setting.odomPath;
      _apiPathVelocity =setting.velPath;
      _apiPathLaser = setting.scanPath;
      // _rosTopicVelocityPublish =
      _apiPathMap =setting.mapPath;
      _apiPathGoal = setting.goalPath;
      _initial = false;
    }
    // _rosTopicNavigation = RosTopic(
    //     '${Provider.of<SettingsProvider>(context, listen: false).topicNavigation}',
    //     _poseStamped);
    // print(_rosTopicNavigation.name);}
  }
  void rungetAPI() {
    if (G_Timer == null) {
      print("run API");
      G_Timer = Timer.periodic(const Duration(seconds: 1), (_) {
        if(!mapImageAvailable){
          loadMapServer();
        }
        loadTopicOdometry();
        loadTopicVelocity();
        loadLaser();
      });
    }
  }
  void stopgetAPI() {
    if (G_Timer != null) {
      G_Timer!.cancel();
      G_Timer = null;
      mapImageAvailable = false;
      _initial = false;
      print("stop API");
    }
  }

  void loadTopicVelocity() {
    Future<http.Response?> _http_vel = fetchData(_apiPathVelocity);
    _http_vel.then((value) {
      Map? cmd_vel = json.decode(value!.body);
      if(cmd_vel!["linear"] == null||cmd_vel["angular"]==null)return;
      _veliocity = GeometryMsgsTwist.conversefromLoad(cmd_vel);
      _veliocityAvailable = true;
      notifyListeners();
    }).catchError((e) {
      _veliocityAvailable = false;
      notifyListeners();
      if (G_Timer != null) {
        G_Timer!.cancel();
        G_Timer = null;
      }
      print("error Vel : " + e.toString());
    });
  }
  void loadLaser() {
    Future<http.Response?> _http_laser = fetchData(_apiPathLaser);
    _http_laser.then((value) {
      Map? _scan = json.decode(value!.body);
      if(_scan==null) return;
       _laser
      ..ranges= _scan["ranges"]
      ..angle_min=_scan["angle_min"]
      ..angle_increment =_scan["angle_increment"];
      // debugPrint(_laser.toString());
    }).catchError((e) {
      _veliocityAvailable = false;
      if (G_Timer != null) {
        G_Timer!.cancel();
        G_Timer = null;
      }
      print("error laser msg : " + e.toString());
    });
  }

  // Odometry
  void loadTopicOdometry() async {
    Future<http.Response?> _http_vel = fetchData(_apiPathOdometry);
    _http_vel.then((value) {
      Map? odom = json.decode(value!.body);
      if(odom?["position"]==null||odom?["orientation"]==null) return;
      _odometry
        ..header.frame_id = "/odom"
        ..pose.pose.position.x = odom!['position']["x"] as double
        ..pose.pose.position.y = odom['position']["y"] as double
        ..pose.pose.position.z = odom['position']["z"] as double
        ..pose.pose.orientation.x = odom['orientation']["x"] as double
        ..pose.pose.orientation.y = odom['orientation']["y"] as double
        ..pose.pose.orientation.z = odom['orientation']["z"] as double
        ..pose.pose.orientation.w = odom['orientation']["w"] as double;
      // print(odom.toString());
      _odometryAvailable = true;
      notifyListeners();
    }).catchError((e) {
      _odometryAvailable = false;
      if (G_Timer != null) {
        G_Timer!.cancel();
        G_Timer = null;
      }
      print("error Odometry : " + e.toString());
    });
  }

  // Navigation goals
  // void publishRosTopicNavigation() async {
  //   print('goal gogo');
  //   await _rosTopicNavigation.publish(twist);
  //
  // }

  // void subscribeRosTopicNavigation() async {
  //     await _rosTopicNavigation.subscription.listen((event) {print(event);
  //     notifyListeners();
  //     });
  //
  // }

  Future<ui.Image> getMapAsImage(Color fill, Color border) {
    final completer = Completer<ui.Image>();
    ui.decodeImageFromPixels(
        _mapImage.toRGBA(fill: fill, border: border),
        _mapImage.info.width,
        _mapImage.info.height,//_mapImage.info.width,
        ui.PixelFormat.rgba8888,
        completer.complete);
    return completer.future;
  }

  void loadMapServer() async {
    Future<http.Response?> _http = fetchData(_apiPathMap);
    _http.then((value) {
      Map? msgs = json.decode(value!.body);
      if(msgs==null) return;
      _mapImage
        ..header.frame_id = "/map"
        ..checkhaveData = msgs['check']
        ..info.width = msgs['info']['width']
        ..info.height = msgs['info']['height']
        ..info.resolution = msgs['info']['resolution']
        ..info.origin.position.x = msgs['info']['origin']['position']['x']
        ..info.origin.position.y = msgs['info']['origin']['position']['y']
        ..info.origin.position.z = msgs['info']['origin']['position']['z']
        ..info.origin.orientation.x = msgs['info']['origin']['orientation']['x']
        ..info.origin.orientation.y = msgs['info']['origin']['orientation']['x']
        ..info.origin.orientation.z = msgs['info']['origin']['orientation']['x']
        ..info.origin.orientation.w = msgs['info']['origin']['orientation']['x']
        ..arraydata.data = listdynamictoInt(msgs['data']);
      mapImageAvailable = true;
      notifyListeners();
      // print(mapImage.info.origin.position.x==msgs['info']['origin']['position']['x']);
    }).catchError((e) {
      mapImageAvailable = false;
      notifyListeners();
      if (G_Timer != null) {
        G_Timer!.cancel();
        G_Timer = null;
      }
      print("error loadMap  " + e.toString());
    });
  }

  Int8List listdynamictoInt(List dynList) {
    List<int> intList = dynList.cast<int>();
    return Int8List.fromList(intList);
  }

  //used by map navigation
  void setactiveWaypoint(Waypoint newWaypoint, BuildContext context) {
    // Waypoint can be reseted to point on map if current goal is canceled
    // if (_activeWaypoint != newWaypoint) {
    //   print('x:${newWaypoint.x}\ty:${newWaypoint.y}');
    //   var _oldWaypoint = _activeWaypoint;
    // }
   final response = http.post(
        Uri.parse(_apiPathGoal),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
        body: jsonEncode(<String, String>{
          'goal': newWaypoint.name!,
        }),
      ).then((res){
        print(res.body);
        if(res.statusCode ==200){
       _activeWaypoint = newWaypoint;
       notifyListeners();
        }
   });
  }

  void setRotationByGoal(Quaternion newRotation, BuildContext context) {
    _activeWaypoint = Waypoint();
    _poseStamped
      ..pose.orientation.x = newRotation.x
      ..pose.orientation.y = newRotation.y
      ..pose.orientation.z = newRotation.z
      ..pose.orientation.w = newRotation.w
      ..header.frame_id = 'map'
      ..pose.position.x = _odometry.pose.pose.position.x
      ..pose.position.y = _odometry.pose.pose.position.y;

  }
}
