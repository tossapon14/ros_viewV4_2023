import 'dart:ui' as ui;
import 'package:ros_view/providers/RosProvider.dart';
import 'package:ros_view/providers/SettingsProvider.dart';
import 'package:ros_view/ros/MapPainter.dart';
import 'package:ros_view/ros/MapShelfButtons.dart';
import 'package:ros_view/ros/ShadowLine.dart';
import 'package:ros_view/ros/StatusInfo.dart';
// import 'package:chatapp/widgets/WaypointDialog.dart';
import 'package:ros_view/ros/WaypointShelf.dart';
import 'package:flutter/material.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:provider/provider.dart';
import 'package:ros_view/ros/MapShelfButtons.dart';

import 'ShadowLine.dart';

class MapPage extends StatefulWidget {
  const MapPage({Key? key}) : super(key: key);

  @override
  _MapPageState createState() => _MapPageState();
}

class _MapPageState extends State<MapPage> with TickerProviderStateMixin {
  ui.Image? previousMap = null;
  final Color colorWhite = Colors.grey[300]!;
  @override
  void initState() {
    Provider.of<RosProvider>(context,listen: false).initializePathAPI(context);
    // TODO: implement initState
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.loose,
      children: <Widget>[
        Positioned(
          bottom: 45,
          left: 0,
          right: 0,
          top: 0,
          child: Provider.of<RosProvider>(context, listen: true)
              .mapImageAvailable
              ? Container(
            // color: Theme.of(context).canvasColor,
              child: Consumer2<SettingsProvider, RosProvider>(
                  builder: (ctx, settingsProvider, rosProvider, child) {
                    assert(rosProvider.mapImage.data != null);
                    final future_img = rosProvider.getMapAsImage(
                        Theme.of(context).backgroundColor, Colors.black);
                    return InteractiveViewer(
                      maxScale: 10,
                      child: Container(
                        width: double.infinity,
                        child: Center(
                          // child: Text("map show"),
                          child: FutureBuilder(
                              initialData: previousMap,
                              future: future_img,
                              builder: (_, img) {
                                if (img.data == null) {
                                  return Text("no Map");
                                }

                                else if(img.connectionState == ConnectionState.done){
                                  // print("done");
                                  previousMap = img.data as ui.Image;
                                  return Map(map: img.data as ui.Image, showGrid:settingsProvider.showMapGrid);
                                }
                                else{
                                  // print("else");
                                  // return Map(map: img.data as ui.Image, showGrid: settingsProvider.showMapGrid);
                                  return Map(map: img.data as ui.Image, showGrid:settingsProvider.showMapGrid);
                                }
                              }),
                        ),
                      ),
                    );
                  }))
              : Consumer<SettingsProvider>(
              builder: (ctx, settingsProvider, child) =>
                  Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('Server ${settingsProvider.url}',
                        style: Theme.of(context).textTheme.caption,
                        textAlign: TextAlign.center),
                    SizedBox(height: 15),
                   Text("Click play to Start")
                  ])),
        ),
        Positioned(
            top:0.0,
            left: 0.0,
            child: StatusInfo()),
        Positioned(
          bottom: 52,
          left: 8.0,
          child: MapShelfButtons(),
        ),
        Positioned(bottom: 0, left: 0, right: 0, child: WaypointShelf()),
        Positioned(
          bottom: 45,
          right: 0,
          left: 0,
          child: ShadowLine(),
        ),
        Positioned(
          bottom: 0,
          right: 0,
          child: Padding(
            padding: const EdgeInsets.only(bottom: 55, right: 10),
            child: Column(mainAxisAlignment: MainAxisAlignment.end, children: [
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: FloatingActionButton(
                    backgroundColor:
                    Theme.of(context).chipTheme.backgroundColor,
                    heroTag: null,
                    onPressed: () {
                      // showDialog(
                      //     context: context, builder: (_){}); //=> WaypointDialog());
                    },
                    child: Icon(Icons.add,
                        color: Theme.of(context).brightness == Brightness.light
                            ? Colors.black45
                            : Colors.white),
                    mini: false),
              ),
            ]),
          ),
        )
      ],
    );
  }
}