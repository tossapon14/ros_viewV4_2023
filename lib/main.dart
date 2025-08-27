import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:ros_view/providers/AppStartProvider.dart';
import 'package:ros_view/providers/RosProvider.dart';
import 'package:ros_view/providers/SettingsProvider.dart';
import 'package:ros_view/ros/MainPage.dart';


void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(MultiProvider(providers: [
    ChangeNotifierProvider(create: (_) => SettingsProvider()),
    ChangeNotifierProvider(create: (_) => RosProvider()),
    ChangeNotifierProvider(create: (_) => AppStateProvider()),
  ], child: MyApp()));
  // runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(

        primarySwatch: Colors.blue,
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({Key? key, required this.title}) : super(key: key);

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
 late Future applicationLoaded;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    applicationLoaded = configureApplication(context);
  }
  Future configureApplication(BuildContext context) {
    // SystemChrome.setEnabledSystemUIOverlays(
    //     [SystemUiOverlay.top, SystemUiOverlay.bottom]);
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
        systemNavigationBarColor: Colors.transparent,
        statusBarColor: Colors.transparent));

    // //Get local storage initialized - for saved waypoints locations
    Provider.of<SettingsProvider>(context, listen: false)
        .localStorageInitialize();
   return Provider.of<SettingsProvider>(context, listen: false).Initialize();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: applicationLoaded,
      builder: (context, snapshot) {
        // print("main.dart ${snapshot.connectionState}");
        if (snapshot.connectionState == ConnectionState.done) {
          return mainApp(context);
        } else {
          return loadingScreen(context);
        }
      },
    );
  }
  Widget loadingScreen(BuildContext context) {
    return MaterialApp(
      home: Scaffold(body: SafeArea(child: Container(child: Text("Load data"),))),
    );
  }
  Widget mainApp(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Voice App',
      themeMode: Provider.of<SettingsProvider>(context, listen: true).appTheme,
      theme: ThemeData(
        brightness: Brightness.light,
        // primaryColor: Colors.blueAccent[300],
        primaryColor: Colors.white,
        secondaryHeaderColor: Colors.blue[50],
        canvasColor: Color.fromRGBO(245, 245, 245, 1),
        appBarTheme: AppBarTheme(elevation: 0),
        backgroundColor: Color.fromRGBO(240, 240, 240, 1),

        // accentColor: Colors.lightBlueAccent[400],
        hintColor: Colors.amber[200],
        scaffoldBackgroundColor: Colors.white,
        chipTheme: ThemeData.light()
            .chipTheme
            .copyWith(backgroundColor: Color.fromRGBO(230, 230, 230, 1)),
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        // primaryColor: Color.fromRGBO(60, 60, 60, 1),
        // scaffoldBackgroundColor: Color.fromRGBO(80, 80, 80, 1),
        // textSelectionHandleColor: Colors.cyanAccent,
        primaryColor: Color.fromRGBO(40, 40, 40, 1),
        canvasColor: Color.fromRGBO(60, 60, 60, 1),
        scaffoldBackgroundColor: Color.fromRGBO(40, 40, 40, 1),
        backgroundColor: Color.fromRGBO(50, 50, 50, 1),
        appBarTheme: AppBarTheme(elevation: 0),
        hintColor: Colors.cyan,
        chipTheme: ThemeData.dark()
            .chipTheme
            .copyWith(backgroundColor: Color.fromRGBO(50, 50, 50, 1)),
      ),

      home: MainPage(),
      // initialRoute: '/',
      // routes: {
      //   '/': (context) => ChatPage(),
      // },
    );
  }

}
