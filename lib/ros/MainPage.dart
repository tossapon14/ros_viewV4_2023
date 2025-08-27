
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:provider/provider.dart';
import 'package:ros_view/providers/AppStartProvider.dart';
import 'package:ros_view/providers/RosProvider.dart';

import 'package:ros_view/ros/ShadowLine.dart';

class MainPage extends StatelessWidget {
  const MainPage({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    // print("MainPage");
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light.copyWith(
          statusBarColor: Colors.transparent,
          systemNavigationBarColor: Theme.of(context).canvasColor,
          systemNavigationBarIconBrightness:
          Theme.of(context).brightness == Brightness.dark
              ? Brightness.light
              : Brightness.dark),
      child: Scaffold(
          extendBody: false,
          appBar: AppBar(
              backgroundColor: Theme.of(context).canvasColor,
              bottom: PreferredSize(
                  preferredSize: const Size.fromHeight(0), child: ShadowLine()),
              toolbarHeight: MediaQuery.of(context).orientation == Orientation.portrait
                  ? null
                  : 45,
              title: Consumer<AppStateProvider>(
              builder: (context, myType, child) => Text(
    myType.appNameHeader[myType.activePageIndex],
        style: TextStyle(
            color: Theme.of(context).brightness == Brightness.light
                ? Colors.black54
                : Colors.white))),
              actions: [
                //IconButtonsForAlternativeNavigation
                MediaQuery.of(context).orientation == Orientation.landscape
                    ? _NavigationIconsRow()
                    : SizedBox(),
                IconButton(
                  tooltip:"Run Map",
                  icon: Icon(MdiIcons.play,
                      // size: 30,
                      color: Theme.of(context).brightness == Brightness.light
                          ? Colors.black54
                          : Colors.white),
                  onPressed: () {
                    // Provider.of<RosProvider>(context, listen: false)
                    //     .loadMapServer(context);
                    Provider.of<RosProvider>(context, listen: false)
                        .rungetAPI();
                  },
                ),

                IconButton(
                  tooltip: "Stop Map",
                  icon: Icon(MdiIcons.stop,
                      // size: 30,
                      color: Theme.of(context).brightness == Brightness.light
                          ? Colors.black54
                          : Colors.white),
                  onPressed: () {
                    Provider.of<RosProvider>(context, listen: false)
                        .stopgetAPI();
                  },
                ),
                IconButton(
                    icon: Icon(MdiIcons.cog,
                        color: Theme.of(context).brightness == Brightness.light
                            ? Colors.black54
                            : Colors.white),
                    onPressed: () {
                      // Navigator.push(
                      //     context,
                      //     MaterialPageRoute(
                      //         builder: (context) => SettingsPageNew()));
                    }),
              ]),
          body:
          Consumer<AppStateProvider>(
              builder: (context, provider, child) => provider.appPages[provider.activePageIndex])),
    );
  }
}
class _NavigationIconsRow extends StatelessWidget {
  const _NavigationIconsRow({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconButton(
          tooltip: "Map View",
          icon: Icon(MdiIcons.earthBox, color: Theme.of(context).brightness == Brightness.light
              ? Colors.black54
              : Colors.white),
          onPressed: () {

          },
        ),
        VerticalDivider(
          width: 0,
        ),
      ],
    );
  }
}