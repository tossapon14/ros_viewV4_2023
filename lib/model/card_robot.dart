import 'package:flutter/material.dart';
class CardRobot extends StatelessWidget {
  String robotName ="";
  String wifi = "";
  double batt =0.0;
  Color color;
  CardRobot({Key? key,required this.robotName,required this.wifi,required this.batt,required this.color}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    print('in class CardRobot');
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Card(
        elevation: 20,
        child: Container(padding: EdgeInsets.all(16.0),
          height: 200,width: double.infinity,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(children: [
                CircleAvatar(
                  minRadius: 30,
                  backgroundColor: color,
                  child: const Icon(
                    Icons.bike_scooter,
                    color: Colors.white,
                    size: 50,
                  ),),
                const Padding(padding: EdgeInsets.all(20)),
                Text(robotName,style: const TextStyle(
                  fontSize: 30,
                )),
                SizedBox(
                  width: 20,
                ),
                CircleAvatar(
                  backgroundColor:
                  Colors.greenAccent,
                  radius: 15,
                ),
                SizedBox(
                  width: 10,
                ),
                Text('ONLINE')
              ],),
              Row(
                children: [
                  const Icon(Icons.wifi),
                  const SizedBox(
                    width: 10,
                  ),
                  Text('${wifi}')
                ],
              ),
              Row(
                children: [
                  Icon(Icons.battery_full),
                  SizedBox(
                    width: 10,
                  ),
                  Text("Battery : ${batt}")
                ],
              ),
              Row(
                children:  [
                  Icon(Icons.settings),
                  SizedBox(
                    width: 10,
                  ),
                  Text("Assing : ----")
                ],
              ),
              Row(
                children: const [
                  Icon(Icons.gps_fixed),
                  SizedBox(
                    width: 10,
                  ),
                  Text("Location : ----")
                ],
              ),
            ],
          ),
        ),
      ),
    );

  }

}