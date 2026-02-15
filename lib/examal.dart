 




import 'package:flutter/material.dart';




class  App extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text('Flutter App'),
        ),
        body: Center(
          child:ElevatedButton(
            onPressed: (){


            }
            , child: Text('Clack'))


        ),
      ),
    );
  }
}
