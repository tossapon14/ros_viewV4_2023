
// import 'package:chatapp/screens/ChatPage.dart';
// import 'package:chatapp/screens/ControllerPage.dart';

import 'package:flutter/cupertino.dart';
import 'package:ros_view/ros/MapPage.dart';
import 'package:provider/provider.dart';

class AppStateProvider extends ChangeNotifier {
  var _activePageIndex = 0;
  static const _appPages = [MapPage()];
  static const _appNameHeader = ["Map view"];

  var _navigationBarPageController =
  PageController(initialPage: 0, keepPage: true);

  void setActivePage(int index) {
    if (index != _activePageIndex) {
      _activePageIndex = index;
      notifyListeners();
    }
  }

  int get activePageIndex => _activePageIndex;
  PageController get navigationBarPageController =>
      _navigationBarPageController;
  List<Widget> get appPages => _appPages;
  List<String> get appNameHeader => _appNameHeader;

}