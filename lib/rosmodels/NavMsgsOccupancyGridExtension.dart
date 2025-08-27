import 'dart:io';
import 'dart:typed_data';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:ros_view/ros_messages/nav_msgs/OccupancyGrid.dart';

extension CallMeBritney on NavMsgsOccupancyGrid {

  Uint8List toRGBA({required Color border, required Color fill}) {
    var buffor = BytesBuilder();
    for (var value in data) {
      switch (value) {
        case -1:
          {
            buffor.add([0,0,0,0]);  //white
            break;
          }
        case 0:
          {
            buffor.add([fill.red, fill.green, fill.blue, fill.alpha]);  //grey
            break;
          }
        default:
          {
            buffor.add([border.red, border.green, border.blue, border.alpha]);   // black wall
            break;
          }
      }
    }
    return buffor.takeBytes();
  }
}