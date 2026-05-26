import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class Detailsscreen extends StatelessWidget {

  final String title;


  const Detailsscreen({
    super.key,
    required this.title

  });

  @override
  Widget build(BuildContext context) {



    // media query

    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;

    List activities = [

      {
        'activity' : 'morning run',
        'time' : ' 7 : 30  AM',
        'performance' : '450 Calories',
      },

      {

        "activity": "Push Workout",
        "time": "08:00 AM",
        "performance": "30 Reps"

      },


       {
        'activity': 'Cycling Session',
        'time': '23 May, 10:00 AM',
        'performance': '450 cal',

      },

      {
        'activity': 'Park Walk',
        'time': '22 May, 6:15 PM',
        'performance': '130 cal',
      },

      {

        "activity": "Evening Walk",
        "time": "6:45 PM",
        "performance": "3 KM"
      }

    ];
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
        
              height: height > 900 ? 450 : height > 600 ? 300 : 200,
              child: Lottie.asset(
                'asset/lottie_anm/runnertoy.json',
              ),
            ),
        
        
            ListView.builder(

            shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),

              itemCount: activities.length,

                itemBuilder: (context , index){

                final item = activities[index];

                return Card(

                  margin: EdgeInsets.all(width * 0.01),

                  child: ListTile(

                    leading: Icon(Icons.fitness_center),

                    title: Text(
                      item ['activity'],

                    ),

                    subtitle: Text(
                      item['time'],
                    ),

                    trailing: Text(
                      item['performance']
                    ),
                  ),
                );
                }
            ),
          ],
        ),
      ),
    );
  }
}
