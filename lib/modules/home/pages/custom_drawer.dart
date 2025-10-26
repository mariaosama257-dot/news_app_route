import 'package:flutter/material.dart';

class CustomDrawer extends StatelessWidget {
  final Function() onTap;
  const CustomDrawer({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black,
      width: MediaQuery.of(context).size.width * 0.7,
      child: Column(
        children: [
        Container(
          alignment: Alignment.center,
          height: MediaQuery.of(context).size.height * 0.22,
          width: double.infinity,
          color: Colors.white,
          child:Text("News App",
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),

      ),
          GestureDetector(
            onTap: () {
              onTap();
            },
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Row(
                spacing: 10,
                children: [
                  Icon(Icons.home_max, color: Colors.white, size: 48),
                  Text("Go To Home",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Divider(color: Colors.white, thickness: 1,indent: 10,endIndent: 15,),

      ],
      ),
    );
  }
}
