import 'package:flutter/material.dart';

class Dailyservice extends StatelessWidget {
  const Dailyservice({super.key});

  @override
  Widget build(BuildContext context) {



  List activity = [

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

    return ListView.builder(


      itemCount: activity.length,

        itemBuilder:(context , index){

        final item= activity[index];

        return Card(

          child: ListTile(
            
            title: Text(
                item['activity']
            ),

            subtitle: Text(
                item['time']
            ),

            trailing: Text(
                item['performance']
            ),
          ),
        );

        }
    );
  }
}
