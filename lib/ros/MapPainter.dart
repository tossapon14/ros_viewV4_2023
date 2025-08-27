import 'package:flutter/material.dart';
import 'package:ros_view/providers/RosProvider.dart';
import 'package:ros_view/providers/SettingsProvider.dart';
import 'package:ros_view/ros_messages/LaserScan.dart';
import 'package:ros_view/ros_messages/nav_msgs/Odometry.dart';
import "package:ros_view/ros_messages/geometry_msgs/Point.dart";

import 'package:ros_view/rosmodels/Waypoint.dart';
import 'dart:ui' as ui;
import 'package:vector_math/vector_math.dart' show radians;
import 'dart:math' as math;
import 'package:provider/provider.dart';

class MapPainter extends CustomPainter {
  final double waveRadius;
  final Color waveAccentColor;
  final Color waveColor;
  final NavMsgsOdometry robotOdom;
  final ui.Image map;
  final WaypointList waypoints;
  final Waypoint activeWaypoint;
  final GeometryMsgsPoint mapOrigin;
  final RosLaserScan laser;

  late Paint wavePaint, wavePaint2, solidPaint, waypointPaint;
  double robotFootprint = 4.0;
  double maxRadius = 15.0;
  double gaps = 5;
  late bool debugGrig;
  double waypointMinSize = 3;
  double waypointRadiusMax = 5;
  int waypointSides = 4;
  final resolution = 0.05;
  final rotationX = 180; // Angle in degrees
  double laserPointSize = 1;
  MapPainter({
    required this.waveRadius,
    required this.waveAccentColor,
    required this.waveColor,
    required this.robotOdom,
    required this.map,
    required this.waypoints,
    required this.activeWaypoint,
    required this.mapOrigin,
    required this.laser,
    this.debugGrig = false,
  }) {
    wavePaint = Paint()
      ..color = waveColor
      ..style = PaintingStyle.fill
      ..strokeWidth = 0.5
      ..isAntiAlias = true;
    wavePaint2 = Paint()
      ..color = waveAccentColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.5
      ..isAntiAlias = true;
    solidPaint = Paint()
      ..color = waveColor
      ..style = PaintingStyle.fill
      ..strokeWidth = 0.5
      ..isAntiAlias = true;
    waypointPaint = Paint()
      ..style = PaintingStyle.fill
      ..strokeWidth = 0.5
      ..isAntiAlias = true;
  }
  double yaw_from_quaternion(double x, double y, double z, double w) {
    double t3 = 2.0 * (w * z + x * y);
    double t4 = 1.0 - 2.0 * (y * y + z * z);
    double yaw_z = math.atan2(t3, t4);
    return yaw_z;
  }

  @override
  void paint(Canvas canvas, Size size) {
    // TODO: implement paint
    canvas.save();
    {
      canvas.translate(0.0, map.height.toDouble());
      double rotationRadians = rotationX * math.pi / 180; // Convert to radians
      canvas.transform(Matrix4.rotationX(rotationRadians).storage);
      canvas.drawImage(map, Offset.zero, Paint());
    }
    canvas.restore();
    canvas.save();
    {
      //translate origin world is bottom left
      canvas.translate(0.0, map.height.toDouble());
      //Siatka do debugowania pozycji na mapie
      //region
      if (debugGrig) {
        for (var i = 0; i <= 20; i++) {
          canvas.drawLine(
            Offset(i / resolution, 0.0),
            Offset(i / resolution, -20 / resolution),
            Paint()..color = Colors.grey.withOpacity(0.3),
          );
          canvas.drawLine(
            Offset(0 / resolution, -i / resolution),
            Offset(20 / resolution, -i / resolution),
            Paint()..color = Colors.grey.withOpacity(0.3),
          );
        }
      }
      //endregion

      //draw waypoints
      var miliseconds = DateTime.now().millisecondsSinceEpoch;
      var animationSizePercent = (miliseconds % 1700) / 1700;
      for (var item in waypoints.waypoints) {
        canvas.save();
        {
          canvas.translate((item.x!- mapOrigin.x) / resolution, -(item.y!- mapOrigin.y) / resolution);
          canvas.drawPath(
              drawNSide(
                6,
                waypointMinSize +
                    (animationSizePercent *
                        (waypointRadiusMax - waypointMinSize)),
              ),
              waypointPaint
                ..color = item.color!.withOpacity(animationSizePercent));
          canvas.restore();
        }
      }

      double robotPositionX =
          (robotOdom.pose.pose.position.x - mapOrigin.x) / resolution;
      // on flutter ui image axis Y  value 0 ,1,2 draw from top to bottom.
      // if you need axis Y from bottom to top. you will multiply by negative.
      double robotPositionY =
          -(robotOdom.pose.pose.position.y - mapOrigin.y) / resolution;
      //draw position
      canvas.translate(robotPositionX, robotPositionY);
      var currentRadius = waveRadius;
      bool drawOnce = true;
      while (currentRadius < maxRadius) {
        //Drawing waypoints
        // for (var item in waypoints.waypoints) {
        //   bool active = item == activeWaypoint;
        //   canvas.save();
        //   canvas.translate(item.x! / resolution, item.y! / resolution);
        //   //---Pulsating inner
        //   if (active) {
        //     canvas.drawPath(
        //         drawNSide(waypointSides, currentRadius * 0.8),
        //         waypointPaint
        //           ..style = PaintingStyle.fill
        //           ..strokeWidth = 1
        //           ..color =
        //           item.color!.withOpacity(1 - currentRadius / maxRadius));
        //   }
        //   //---Pulsating outer
        //   canvas.drawPath(
        //       drawNSide(waypointSides, currentRadius * 0.8),
        //       waypointPaint
        //         ..style = PaintingStyle.stroke
        //         ..strokeWidth = active ? 1 : 0.2
        //         ..color =
        //         item.color!.withOpacity(1 - currentRadius / maxRadius));
        //   //---Solid shape
        //   canvas.drawPath(
        //       drawNSide(waypointSides, 3),
        //       waypointPaint
        //         ..style = PaintingStyle.fill
        //         ..color = item.color!.withOpacity(1));
        //   canvas.restore();
        // }
        //Drawing robot
        canvas.drawCircle(
            Offset.zero,
            currentRadius,
            wavePaint2
              ..color =
                  wavePaint2.color.withOpacity(1 - currentRadius / maxRadius));
        //---Drawing Cone shape
        if (drawOnce) {
          var robotRotation = yaw_from_quaternion(
              robotOdom.pose.pose.orientation.x,
              robotOdom.pose.pose.orientation.y,
              robotOdom.pose.pose.orientation.z,
              robotOdom.pose.pose.orientation.w);
          canvas.rotate(-robotRotation);

          var rect = Rect.fromCircle(
            center: Offset.zero,
            radius: 12.0,
          );

          var gradient = RadialGradient(
            colors: [
              waveColor.withOpacity(0),
              waveColor.withOpacity(0),
              waveAccentColor.withOpacity(0.7),
              waveAccentColor.withOpacity(0.0),
            ],
            stops: [0.0, 0.30, 0.31, 1.0],
          );

          //---/---/create the Shader from the gradient and the bounding square
          var paint = Paint()..shader = gradient.createShader(rect);

          canvas.drawPath(drawCone(15, 55), paint..isAntiAlias = true);
          // draw robot
          canvas.drawCircle(Offset.zero, 3, solidPaint);
          //draw laser
          for (int i = 0; i < laser.ranges.length; i++) {
            double range = laser.ranges[i].toDouble();
            if (range != 0.0) {
              double rad = laser.angle_min + i * laser.angle_increment;
              double dx = (range * math.cos(rad) / resolution) - laserPointSize;
              double dy =
                  (range * math.sin(-rad) / resolution) - laserPointSize;
              canvas.drawRect(
                  Offset(dx, dy) & Size(laserPointSize, laserPointSize),
                  Paint()..color = Colors.red);
            }
          }
          drawOnce = false;
        }
        // canvas.drawCircle(
        //     robotCenter,
        //     currentRadius,
        //     wavePaint
        //       ..color =
        //       wavePaint.color.withOpacity(1 - currentRadius / maxRadius));
        currentRadius += 7;
      }
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) {
    return true;
  }

  Path drawNSide(int sides, double radius) {
    assert(sides >= 3);
    final shape = Path();
    var angle = (math.pi * 2) / sides;
    // Offset firstPoint = Offset(radius * math.cos(0.0), radius * math.sin(0.0));
    Offset firstPoint = Offset(radius * 1, 0);
    shape.moveTo(firstPoint.dx, firstPoint.dy);
    for (int i = 1; i <= sides; i++) {
      double shapeX = radius * math.cos(angle * i);
      double shapeY = radius * math.sin(angle * i);
      shape.lineTo(shapeX, shapeY);
    }
    shape.close();
    return shape;
  }

  //
  Path drawCone(double radius, double angle) {
    angle /= 2;
    final shape = Path();
    Offset firstPoint = Offset(0, 0);
    Offset secondPoint = Offset(
        radius * math.cos(radians(-angle)), radius * math.sin(radians(-angle)));
    Offset thirdPoint = Offset(
        radius * math.cos(radians(angle)), radius * math.sin(radians(angle)));
    var rect = Rect.fromCircle(
      center: Offset(0, 0),
      radius: radius,
    );

    shape.moveTo(firstPoint.dx, firstPoint.dy);
    shape.lineTo(secondPoint.dx, secondPoint.dy);
    shape.arcToPoint(thirdPoint, radius: Radius.circular(radius));

    shape.close();
    return shape;
  }
}

class Map extends StatefulWidget {
  const Map({Key? key, required this.map, this.showGrid})
      : assert(map != null),
        super(key: key);
  final ui.Image map;
  final showGrid;

  @override
  _MapState createState() {
    // TODO: implement createState
    return _MapState();
  }
}

class _MapState extends State<Map> with SingleTickerProviderStateMixin {
  double waveRadius = 0.0;
  late Animation<double> _animation;
  late AnimationController controller;

  @override
  void initState() {
    super.initState();
    controller = AnimationController(
        duration: Duration(milliseconds: 2000), vsync: this);

    controller.forward();

    controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        controller.reset();
      } else if (status == AnimationStatus.dismissed) {
        controller.forward();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    _animation = Tween(begin: 0.0, end: 10.0).animate(controller)
      ..addListener(() {
        setState(() {
          waveRadius = _animation.value;
        });
      });
    return FittedBox(
      child: SizedBox(
        width: widget.map.width.toDouble(),
        height: widget.map.height.toDouble(),
        child: RepaintBoundary(
          child: CustomPaint(
            painter: MapPainter(
                map: widget.map,
                debugGrig: widget.showGrid,
                waveRadius: waveRadius,
                waveAccentColor: Colors.cyanAccent,
                waveColor: Colors.cyanAccent,
                mapOrigin: Provider.of<RosProvider>(context)
                    .mapImage
                    .info
                    .origin
                    .position,
                robotOdom: Provider.of<RosProvider>(context).odometry,
                waypoints: Provider.of<SettingsProvider>(context).waypoints,
                laser: Provider.of<RosProvider>(context).laser,
                activeWaypoint:
                    Provider.of<RosProvider>(context).activeWaypoint),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }
}
