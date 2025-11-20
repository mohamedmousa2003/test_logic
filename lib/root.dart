
import 'package:flutter/material.dart';
import 'package:test_logic/screens/fifty/pagination.dart';
import 'package:test_logic/screens/forth/form.dart';
import 'package:test_logic/screens/one/image_selection.dart';
import 'package:test_logic/screens/one/multi_selection.dart';
import 'package:test_logic/screens/one/single_selection.dart';
import 'package:test_logic/screens/one/toggle_selection.dart';
import 'package:test_logic/screens/thire/search_feature.dart';
import 'package:test_logic/screens/two/upload_file.dart';
import 'package:test_logic/screens/two/upload_image.dart';
import 'package:test_logic/screens/two/upload_multi_imgs.dart';
import 'package:test_logic/screens/two/upload_video.dart';

class Root extends StatefulWidget {
  const Root({super.key});

  @override
  State<Root> createState() => _RootState();
}

class _RootState extends State<Root> {
  final PageController controller =PageController();
  List<Widget> screen =[

    //? one Screen
    SingleSelection(),
    ImageSelection(),
    ToggleSelection(),
    MultiSelection(),

    //? two
    UploadImage(),
    UploadMultiImages(),
    UploadVideo(),
    UploadFile(),

    //? three
    SearchFeature(),

    //? four
    FormLesson(),

    //? five
    Pagination(),

  ];
  int selectScreen=0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(

        body: PageView(
          physics: NeverScrollableScrollPhysics(),
          controller: controller,
          onPageChanged: (value) {
            selectScreen=value;
          },
          children: screen,
        ),

      bottomNavigationBar: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 50.0,vertical: 20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            GestureDetector(
              onTap: () {
                setState(() {
                  controller.jumpToPage(selectScreen-1);
                });
              },
              child: Container(
                height: 50,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: Colors.grey,
                    width: 2
                  )
                ),
                child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 5,horizontal: 20),
                    child: Icon(Icons.arrow_back,color: Colors.black,)
                ),
              ),
            ),
            SizedBox(width: 40,),
            GestureDetector(
              onTap: () {
                setState(() {
                  controller.jumpToPage(selectScreen + 1);
                });
              },
              child: Container(
                height: 50,
                decoration: BoxDecoration(
                  color: Colors.black,
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 5,horizontal: 20),
                  child: Row(
                    children: [
                      Text("Next Page",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),),
                      SizedBox(width: 20,),
                      Icon(Icons.arrow_forward,color: Colors.white,)
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),

    );
  }
}
