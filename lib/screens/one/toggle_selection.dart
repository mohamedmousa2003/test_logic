import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ToggleSelection extends StatefulWidget {
  const ToggleSelection({super.key});

  @override
  State<ToggleSelection> createState() => _ToggleSelectionState();
}

class _ToggleSelectionState extends State<ToggleSelection> {
  bool isFollow =false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                CircleAvatar(
                  radius: 120,
                  backgroundImage: AssetImage("assets/mohamed.jpg"),
                ),
                Positioned(
                  bottom: -20,
                  left: 0,
                  right: 0,
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        isFollow = !isFollow;
                      });
                    },
                    child: CircleAvatar(
                      radius: 20,
                      backgroundColor: isFollow? Colors.grey :Colors.blue,
                      child: Icon(
                        isFollow?
                        CupertinoIcons.add:
                        CupertinoIcons.check_mark,
                        color: Colors.white,
                      )
                    ),
                  ),
                ),
              ],
            ),
            Container(
              margin: EdgeInsets.symmetric(vertical: 50),
              padding: EdgeInsets.symmetric(horizontal: 20,vertical: 8),
              decoration: BoxDecoration(
                color: Colors.black87,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                      isFollow?
                      CupertinoIcons.add:
                      CupertinoIcons.check_mark,
                      color: isFollow? Colors.white:Colors.blue),
                  SizedBox(width: 10),
                  Text(
                    "Mohamed Mousa",
                    style: TextStyle(
                      color: isFollow? Colors.white:Colors.blue,
                      fontSize: 18,
                      fontWeight: FontWeight.bold
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),

      ),
    );
  }
}
