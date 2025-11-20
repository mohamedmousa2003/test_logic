import 'package:flutter/material.dart';

class ImageSelection extends StatefulWidget {
  const ImageSelection({super.key});

  @override
  State<ImageSelection> createState() => _ImageSelectionState();
}

class _ImageSelectionState extends State<ImageSelection> {
  List<String> photo=[
    "assets/laptop/labtop1.png",
    "assets/laptop/labtop2.png",
    "assets/laptop/labtop3.png",
    "assets/laptop/labtop1.png",
    "assets/laptop/labtop2.png",
    "assets/laptop/labtop3.png",
  ];
  int selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: Color(0xfffdee00),
      backgroundColor: Colors.white,
      body: Column(
        children: [
          SizedBox(
            width: double.infinity,
            height: 400,
            child: Image.asset(photo[selectedIndex],fit: BoxFit.cover,),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: List.generate(
                  photo.length, 
                  (index) {
                    return GestureDetector(
                      onTap: (){
                        setState(() {
                          selectedIndex=index;
                        });
                      },
                      child: AnimatedContainer(
                        duration: Duration(seconds: 50000),
                        child: Container(
                          height: selectedIndex==index?150:130,
                          margin: EdgeInsets.symmetric(horizontal: 5),
                          decoration: BoxDecoration(
                              // color: selectedIndex==index?Colors.white:Colors.transparent,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color:  selectedIndex==index?Colors.blue:Colors.grey,
                              width: 2,
                            )
                          ),
                         child: Image.asset(photo[index],fit: BoxFit.cover,),
                        ),
                      ),
                    );
                  },
              ),
            ),
          )
        ],
      ),
    );
  }
}
