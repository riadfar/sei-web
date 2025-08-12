import 'package:flutter/material.dart';

import '../../../constants.dart';

class NewsScreen extends StatelessWidget {
  const NewsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(child: Column(
      children: [
        Image.asset('assets/icons/news.png', width: 80,color:accColor,),
        SizedBox(height: 50,),
        Text("News Screen \nComing soon...",style: TextStyle(fontSize: 32,color: Colors.white),textAlign: TextAlign.center,),
      ],
    ));
  }
}
