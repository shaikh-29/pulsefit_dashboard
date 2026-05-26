
import 'package:flutter/cupertino.dart';

class GretingData{


  late final String greting;
  late final  String animation;

  GretingData ({
    required this.greting,
    required this.animation,
});
}

GretingData GetGreting() {
  final hour = DateTime
      .now()
      .hour;

  if (hour < 12) {
    return GretingData(
      greting: 'Good morning ',
      animation: 'asset/lottie_anm/morningsun.json',

    );
  } else if (hour < 17 ){

    return GretingData(
        greting: 'Good Afternoon ',
        animation: 'asset/lottie_anm/afternoonsun.json',

    );
  }else if ( hour >= 17 && hour < 21){
    return GretingData(
        greting: 'good evening ',
        animation: 'asset/lottie_anm/eveningsun.json'
    );

  } else{
    return GretingData(
        greting: 'good night ',
        animation: 'asset/lotti_anm/sleepmoon.json',
    );
  }
}

