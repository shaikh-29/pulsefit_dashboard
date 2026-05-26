import 'package:flutter/material.dart';
import '../services/WeeklyServices.dart';
// import '../services/weekly_service.dart';

class WeeklyScreen extends StatelessWidget {

  const WeeklyScreen({super.key});

  @override
  Widget build(BuildContext context) {

    // SERVICE DATA
    List data = WeeklyService.weeklyData;

    return Padding(
      padding: const EdgeInsets.all(15),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [

          // TITLE
          Text(
            'Weekly Progress',

            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),

          SizedBox(height: 20),

          // WEEKLY CARDS
          Expanded(
            child: ListView.builder(

              itemCount: data.length,

              itemBuilder: (context, index) {

                final item = data[index];

                return Container(

                  margin: EdgeInsets.only(bottom: 15),
                  padding: EdgeInsets.all(15),

                  decoration: BoxDecoration(

                    color: Colors.black,

                    borderRadius:
                    BorderRadius.circular(20),

                  ),

                  child: Row(
                    mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,

                    children: [

                      // DAY + PROGRESS
                      Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.start,

                        children: [

                          Text(
                            item['day'],

                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          SizedBox(height: 8),

                          Text(
                            "Calories : ${item['calories']} cal",
                          ),

                          Text(
                            "Steps : ${item['steps']}",
                          ),
                        ],
                      ),

                      // ICON
                      CircleAvatar(
                        radius: 28,

                        child: Icon(
                          Icons.show_chart,
                          size: 30,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}