import 'package:flutter/material.dart';
import 'package:pulsefit_dashboard/Screens/WeeklyScreen.dart';
import 'package:pulsefit_dashboard/Widget/CustomCard.dart';
import 'package:lottie/lottie.dart';
import '../services/DailyService.dart';
import '../services/GretingLogic.dart';
import 'DetailsScreen.dart';

class Homescreen extends StatefulWidget {

  final bool isDark;
  final VoidCallback changeTheme;

  const Homescreen({
    super.key,
    required this.isDark,
    required this.changeTheme,
  });

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen>
    with SingleTickerProviderStateMixin {

  // TAB CONTROLLER
  late TabController _tabController;

  @override
  void initState() {
    super.initState();

    _tabController = TabController(
      length: 2,
      vsync: this,
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  // greeting
  final data = GetGreting();

  // username
  String name = 'samir';

  @override
  Widget build(BuildContext context) {

    // DATE TIME
    DateTime now = DateTime.now();

    List months = [
      "January",
      "February",
      "March",
      "April",
      "May",
      "June",
      "July",
      "August",
      "September",
      "October",
      "November",
      "December"
    ];

    String currentTime =
        "${now.hour}:${now.minute}  ${now.day} ${months[now.month - 1]} ${now.year}";

    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;

    return Scaffold(

      appBar: AppBar(
        elevation: 15,
        toolbarHeight: height * 0.09,

        title: Text(
          'PulseFit',

          style: Theme.of(context)
              .textTheme
              .bodyLarge!
              .copyWith(
            fontSize: width > 600 ? 40 : 30,
          ),
        ),

        backgroundColor:
        Theme.of(context).colorScheme.primary,

        actions: [

          Row(
            children: [

              IconButton(
                onPressed: widget.changeTheme,

                icon: Icon(
                  widget.isDark
                      ? Icons.light_mode
                      : Icons.dark_mode,

                  size: width > 600 ? 50 : 40,
                ),
              ),

              SizedBox(width:  width * 0.01),
              Icon(
                Icons.person,
                size: width > 600 ? 50 : 40,
              ),

              SizedBox(width: 10),
            ],
          ),
        ],
      ),

      // BODY
      body: SingleChildScrollView(
        child: SafeArea(
        
          child: Column(
            children: [
        
              // TOP CARD

              Padding(
                padding: EdgeInsets.all(height * 0.01),
        
                child: Card(
                  color: Theme.of(context).cardColor,
                  elevation: 15,
        
                  child: Row(
                    mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,
        
                    children: [
        
                      Padding(
                        padding: const EdgeInsets.all(20),

                        child: Column(
                          crossAxisAlignment:
                          CrossAxisAlignment.start,

                          children: [

                            Text(

                              data.greting,

                              style: Theme.of(context)
                                  .textTheme
                                  .bodyLarge!
                                  .copyWith(
                                fontSize:
                                width > 600
                                    ? 40
                                    : 25,
                              ),
                            ),

                            Text(
                              name,

                              style: Theme.of(context)
                                  .textTheme
                                  .bodyLarge!
                                  .copyWith(
                                fontSize:
                                width > 600
                                    ? 40
                                    : 20,
                              ),
                            ),

                            SizedBox(
                              height: height * 0.02,
                            ),

                            Text(currentTime, style: Theme.of(context).textTheme.bodyLarge,),
                          ],
                        ),
                      ),
        
                      Lottie.asset(
                        data.animation,
                        height: height > 900 ? 250 : height > 600 ? 200 : 100,
                      ),
                    ],
                  ),
                ),
              ),



              // GRID CARDS
                Padding(
                  padding: const EdgeInsets.all(10),
        
                  child: GridView.count(

                      shrinkWrap: true,

                    physics:
                     NeverScrollableScrollPhysics(),
        
                    crossAxisCount:
                    width > 900
                        ? 4
                        : width > 600
                        ? 3
                        : 2,
        
                    crossAxisSpacing: width * 0.02,
                    mainAxisSpacing: 15,
        
                    children: [
        
                      GestureDetector(

                        onTap: () {

                         Navigator.push(context, MaterialPageRoute(
                             builder: (context) => Detailsscreen(
                                 title: 'cardio')
                         )
                         );

                        },

                        child: GridCard(
                          context,
                          'Cardio',
                          Icons.favorite_rounded,
                          Colors.red,
                        ),
                      ),



                      // strenght


                      GestureDetector(
                        onTap: (){

                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => Detailsscreen(
                                      title: 'Strength'
                                  )
                              )
                          );
                        },


                        child: GridCard(
                          context,
                          'Strength',
                          Icons.fitness_center,
                          Colors.lightBlue.shade200,
                        ),
                      ),



                      // flexibility


                      GestureDetector(

                        onTap: (){

                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => Detailsscreen(
                                      title: 'flexibility'
                                  )
                              )
                          );
                        },


                        child: GridCard(
                          context,
                          'Flexibility',
                          Icons.self_improvement,
                          Colors.deepOrange.shade400,
                        ),
                      ),


                      // diet

        
                      GestureDetector(
                        onTap: (){

                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => Detailsscreen(
                                      title: 'diet'
                                  )
                              )
                          );
                        },
                        child: GridCard(
                          context,
                          'Diet',
                          Icons.restaurant_menu,
                          Colors.green,
                        ),
                      ),
                    ],
                  ),
                ),

        
              // TAB BAR
              TabBar(
                controller: _tabController,
        
                tabs: const [
        
                  Tab(
                    text: 'Daily Stats',
                  ),
        
                  Tab(
                    text: 'Weekly Trends',
                  ),
                ],
              ),
        
              // TAB VIEW
              SizedBox(
                height: 250,
        
                child: TabBarView(

                  controller: _tabController,

                  children: [

                    // DAILY
                    Dailyservice(),

                    // WEEKLY

                    WeeklyScreen(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}