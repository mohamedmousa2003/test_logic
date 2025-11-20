import 'package:flutter/material.dart';

class SingleSelection extends StatefulWidget {
  const SingleSelection({super.key});

  @override
  State<SingleSelection> createState() => _SingleSelectionState();
}

class _SingleSelectionState extends State<SingleSelection> {
  List<Map> gifts = [
    {
      "name" : "Lion",
      "image" : "assets/animals/lion.png",
    },
    {
      "name" : "cow",
      "image" : "assets/animals/cow.png",
    },
    {
      "name" : "deer",
      "image" : "assets/animals/deer.png",
    },
    {
      "name" : "rat",
      "image" : "assets/animals/rat.png",
    },
    {
      "name" : "giraffe",
      "image" : "assets/animals/giraffe.png",
    },
    {
      "name" : "tiger",
      "image" : "assets/animals/tiger.png",
    },
    {
      "name" : "white-tiger",
      "image" : "assets/animals/white-tiger.png",
    },
    {
      "name" : "pingeon",
      "image" : "assets/animals/pingeon.png",
    },
    {
      "name" : "rat",
      "image" : "assets/animals/rat.png",
    },
  ];

  int? selectIndex;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: GridView.builder(
        padding: EdgeInsets.only(top: 80,left: 5,right: 5,bottom: 30),
        itemCount: gifts.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
            crossAxisSpacing: 10,
            mainAxisSpacing: 30,
            childAspectRatio: 0.7
          ),
          itemBuilder: (context, index) {
            return GestureDetector(
              onTap: () {
                setState(() {
                  selectIndex=index;
                });
              },
              child: Stack(
                children: [
                 selectIndex==index? Padding(
                    padding: const EdgeInsets.only(top: 20),
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(colors: [
                          Colors.black12,
                          Colors.black26,
                          Colors.black12,
                        ]),
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ) :SizedBox.shrink(),
                  Column(
                    children: [
                      Image.asset(gifts[index]['image'],height: selectIndex==index?150:120,fit: BoxFit.cover,),
                      Text(selectIndex==index? "":"${gifts[index]['name']}",
                        style: TextStyle(
                            color: Colors.black,
                          fontSize: 18,
                          fontWeight: FontWeight.bold
                        ),),
                    ],
                  ),
                  selectIndex==index? Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Container(
                      padding: EdgeInsets.symmetric(vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.pinkAccent,
                        borderRadius: BorderRadius.circular(4)
                      ),
                      child: Text(
                        textAlign: TextAlign.center,
                        "Send",style: TextStyle(
                          fontWeight: FontWeight.bold,
                        fontSize: 18,
                        color: Colors.white
                      ),),
                    ),
                  ) :SizedBox.shrink()
                ],
              ),
            );
          },
      ),
        
    );
  }
}
