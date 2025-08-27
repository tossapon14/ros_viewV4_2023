import 'package:ros_view/rosmodels/Waypoint.dart';
import 'package:flutter/material.dart';


class SettingsProvider extends ChangeNotifier {
  // JSON storage for objects like Waypoints
  bool _localAppStorageInitialized = false;
  bool get localAppStorageInitialized => _localAppStorageInitialized;
  static const String _url = "http://192.168.87.3:8000/";
  final String roboturl = _url;
  static const String _mapPath = _url+'map';
  static const String _velPath = _url+'cmdvel';
  static const String _odomPath = _url+'robotpose';
  static const String _scanPath = _url+'scan';
  static const String _goalPath = _url+'sendgoal';
  String get url=>_url;
  String get mapPath=>_mapPath;
  String get velPath=>_velPath;
  String get odomPath=>_odomPath;
  String get scanPath=>_scanPath;
  String get goalPath=>_goalPath;
  void addToWaypoints(Waypoint waypoint) {
    _waypoints.waypoints.add(waypoint);
    notifyListeners();
  }

  void editWaypoint(Waypoint oryginal, Waypoint edited) {
    var index =
    _waypoints.waypoints.indexWhere((element) => element == oryginal);
    print('found the same waypoint');
    _waypoints.waypoints.remove(oryginal);
    _waypoints.waypoints.insert(index, edited);
    notifyListeners();
  }

  Waypoint findWaypointByName(String name) {
    return _waypoints.waypoints.elementAt(
        _waypoints.waypoints.indexWhere((element) => element.name == name));
  }

  void removeWaypoint(Waypoint waypoint) {
    _waypoints.waypoints.remove(waypoint);
    notifyListeners();
  }
  late WaypointList _waypoints;

  WaypointList get waypoints => _waypoints;

  // Shared preferences settings
  bool _initialized = false;


  int _themeModeIndex = 0;
  int? get themeModeIndex => _themeModeIndex;

  ThemeMode? _appTheme;
  ThemeMode? get appTheme => _appTheme;

  bool _limitAnimations = true;
  bool get limitAnimations => _limitAnimations;

  bool? _showNavigationBarLabels;
  bool? get showNavigationBarLabels => _showNavigationBarLabels;

  bool? _useTopicsOverWebView;
  bool? get useTopicsOverWebView => _useTopicsOverWebView;

  late bool _showMapGrid ;
  bool get showMapGrid => _showMapGrid;

  // Textfields controller strings

  void _initializeTheme() {
    switch (_themeModeIndex) {
      case 0:
        {
          _appTheme = ThemeMode.light;

          break;
        }
      case 1:
        {
          _appTheme = ThemeMode.dark;
          break;
        }
      case 2:
        {
          _appTheme = ThemeMode.system;
          break;
        }
    }
  }


  // Run on app start

  // Load saved preferences from Shared preferences
  Future Initialize() async {
    if (!_initialized) {
      _initializeTheme();
      // Set controllers strings
      _showMapGrid = false;
      _initialized = true;
    }
  }

  void localStorageInitialize() {
    // final localAppStorage = LocalStorage('localAppStorage');
    bool Initialized = false;
    if (!Initialized) {
      // Waypoints from sample turtlebot3 home 3d simulated environmental map, based on true storry
      _waypoints =
          WaypointList([
            Waypoint(name: '1', color: Colors.green, x: 2, y: -1),
            Waypoint(name: '2', color: Colors.yellow, x: 1.7, y: 2),
            Waypoint(name: '3', color: Colors.pink, x: 0, y: 0),
            Waypoint(name: '4', color: Colors.blue, x: -1.5, y: 1),
          ]);

      _localAppStorageInitialized = true;
    }
  }

  // void localStorageSave() async {
  //   final localAppStorage = LocalStorage('localAppStorage');
  //   await localAppStorage.setItem('waypoints', _waypoints);
  // }
  //
  // // Run on back button from settings if not saved
  // // Save current preferences to Shared preferences
  // void savePrefs() async {
  //   Future<SharedPreferences> _prefs = SharedPreferences.getInstance();
  //   final SharedPreferences prefs = await _prefs;
  //   _saveTheme();
  //   prefs.setInt('themeModeIndex', themeModeIndex);
  //   prefs.setBool('limitAnimations', limitAnimations);
  //   prefs.setBool('showNavigationBarLabels', showNavigationBarLabels);
  //   prefs.setBool('useTopicsOverWebView', useTopicsOverWebView);
  //   prefs.setString('ipAdressMainServer', ipAdressMainServer);
  //   prefs.setString('ipAdressDevice', ipAdressDevice);
  //   prefs.setString('topicOdometry', topicOdometry);
  //   prefs.setString('topicCamera', topicCamera);
  //   prefs.setString('topicBattery', topicBattery);
  //   prefs.setString('topicVelocity', topicVelocity);
  //   prefs.setString('topicMap', topicMap);
  //   prefs.setString('topicNavigation', topicNavigation);
  //   prefs.setString('topicChatter', topicChatter);
  //   prefs.setString('webCameraAdress', webCameraAdress);
  //   prefs.setString('webMapAdress', webMapAdress);
  //
  //   // Map View
  //   prefs.setBool('showMapGrid', showMapGrid);
  //
  //   notifyListeners();
  // }

  void setTheme(ThemeMode value) {
    _appTheme = value;
    notifyListeners();
  }

  void setLimitAnimations(bool value) {
    _limitAnimations = value;
    notifyListeners();
  }

  void setShowNavigationBarLabels(bool value) {
    _showNavigationBarLabels = value;
    notifyListeners();
  }

  void setUseTopicsOverWebView(bool value) {
    _useTopicsOverWebView = value;
    notifyListeners();
  }

  void setMapGrid( bool value) {
    _showMapGrid = value;
  }
  void toggleMapGrid() {
    _showMapGrid = !_showMapGrid;
    notifyListeners();
  }
}