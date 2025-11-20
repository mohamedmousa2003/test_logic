import 'package:flutter/material.dart';

class MultiSelection extends StatefulWidget {
  const MultiSelection({super.key});

  @override
  State<MultiSelection> createState() => _MultiSelectionState();
}

class _MultiSelectionState extends State<MultiSelection> {
  List<String> types = [
    "News",
    "Health",
    "Cooking",
    "Entertainment",
    "Sport",
    "Football",
    "Tech",
    "Flutter",
    "Ai",
    "Trending",
    "Fashion & Dressing",
    "LifeStyle",
  ];

  Set<String> selectTypes={};
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 140),
          Text("What do you want to see on X?",style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold
          )),
          SizedBox(height: 30),
          Wrap(
            children: List.generate(
                types.length,
                (index) {
                  final type =types[index];
                  final selectIndex=selectTypes.contains(type);
                  return GestureDetector(
                    onTap: (){
                      setState(() {
                        if(!selectIndex){
                          selectTypes.add(type);
                        }else{
                          selectTypes.remove(type);
                        }
                      });
                    },
                    child: AnimatedContainer(
                      duration: Duration(milliseconds: 200),
                      padding: EdgeInsets.symmetric(horizontal: 30,vertical: 10),
                      margin: EdgeInsets.symmetric(horizontal: 10,vertical: 5),
                      decoration: BoxDecoration(
                        color: selectIndex? Colors.blue:Colors.grey.shade900,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(type, style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        fontSize: 17,
                      )),
                    ),
                  );
                },
            )
          ),

          SizedBox(height: 40,),
          Wrap(
            children: selectTypes.map((e) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Text(e,style: TextStyle(
                    fontSize: 20,
                    color: Colors.blue,
                    fontWeight: FontWeight.bold
                ),),
              );
              },).toList()

          )
        ],
      ),
    );
  }
}
