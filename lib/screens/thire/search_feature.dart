import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class SearchFeature extends StatefulWidget {
  const SearchFeature({super.key});

  @override
  State<SearchFeature> createState() => _SearchFeatureState();
}

class _SearchFeatureState extends State<SearchFeature> {
  final TextEditingController _controller = TextEditingController();

  List<Map> products = [
    {
      "image":
      "https://plus.unsplash.com/premium_photo-1664392147011-2a720f214e01?w=800&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8cHJvZHVjdHxlbnwwfHwwfHx8MA%3D%3D",
      "title": "Brown Women Bag",
      "price": 70,
    },
    {
      "image":
      "https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=800&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MXx8cHJvZHVjdHxlbnwwfHwwfHx8MA%3D%3D",
      "title": "White Watch 40",
      "price": 130,
    },
    {
      "image":
      "https://images.unsplash.com/photo-1541643600914-78b084683601?w=800&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8NXx8cHJvZHVjdHxlbnwwfHwwfHx8MA%3D%3D",
      "title": "Men Chanel Perfume",
      "price": 2000,
    },
    {
      "image":
      "https://images.unsplash.com/photo-1572635196237-14b3f281503f?w=800&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8OHx8cHJvZHVjdHxlbnwwfHwwfHx8MA%3D%3D",
      "title": "Black Modern Glasses",
      "price": 1400,
    },
    {
      "image":
      "https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=800&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTF8fHByb2R1Y3R8ZW58MHx8MHx8fDA%3D",
      "title": "Men Nike Shoes",
      "price": 150,
    },
  ];

  List<Map> filterList = [];
  String selectedCategory = "All";

  @override
  void initState() {
    filterList = products;
    super.initState();
  }

  void _filterPrice() {
    setState(() {
      filterList = List<Map>.from(products);
      filterList.sort((a, b) => b['price'].compareTo(a['price']));
    });
  }

  void _filterAlpha() {
    setState(() {
      filterList = List<Map>.from(products);
      filterList.sort((a, b) => a['title'].compareTo(b['title']));
    });
  }

  void _searchFunction(String keyWord) {
    setState(() {
      filterList = products.where((product) {
        final title = product['title'].toString().toLowerCase();
        final input = keyWord.toLowerCase();
        return title.contains(input);
      }).toList();
    });
  }

  Widget categoryButton(String category) {
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedCategory = category;
          _searchFunction(category == "All" ? "" : category);
        });
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 20),
        height: 30,
        decoration: BoxDecoration(
          color: selectedCategory == category ? Colors.blue : Colors.grey,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Center(
            child: Text(
              category,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            )),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 60),
              SizedBox(
                height: 40,
                child: TextField(
                  controller: _controller,
                  cursorColor: Colors.blue,
                  cursorHeight: 16,
                  onChanged: (value) {
                    setState(() {}); // لتحديث X icon
                    _searchFunction(value);
                  },
                  decoration: InputDecoration(
                    enabledBorder: OutlineInputBorder(),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(color: Colors.blue, width: 2),
                    ),
                    hintText: "Search",
                    filled: true,
                    contentPadding: EdgeInsets.symmetric(horizontal: 1),
                    prefixIcon: Icon(CupertinoIcons.search),
                    suffixIcon: _controller.text.isEmpty
                        ? null
                        : GestureDetector(
                      onTap: () {
                        setState(() {
                          _controller.clear();
                          _searchFunction('');
                          selectedCategory = "All";
                        });
                      },
                      child: Icon(
                        CupertinoIcons.clear,
                        size: 18,
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20),
              Row(
                children: [
                  categoryButton("All"),
                  SizedBox(width: 10),
                  categoryButton("Men"),
                  SizedBox(width: 10),
                  categoryButton("Women"),
                  SizedBox(width: 10),
                  categoryButton("Nike"),
                ],
              ),
              SizedBox(height: 30),
              Row(
                children: [
                  GestureDetector(
                    onTap: _filterPrice,
                    child: Row(
                      children: [
                        Icon(Icons.filter_alt, color: Colors.blue),
                        SizedBox(width: 5),
                        Text(
                          "Highest to Lowest",
                          style: TextStyle(color: Colors.black, fontSize: 15),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: 10),
                  GestureDetector(
                    onTap: _filterAlpha,
                    child: Row(
                      children: [
                        Icon(Icons.filter_list_sharp, color: Colors.blue),
                        SizedBox(width: 5),
                        Text(
                          "A - Z",
                          style: TextStyle(color: Colors.black, fontSize: 15),
                        ),
                      ],
                    ),
                  ),
                  Spacer(),
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        filterList = List<Map>.from(products);
                        selectedCategory = "";
                        _controller.clear();
                      });
                    },
                    child: Container(
                      padding:
                      EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                      decoration: BoxDecoration(
                        color: Colors.green,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.clear, color: Colors.white, size: 15),
                          SizedBox(width: 5),
                          Text(
                            "Clear Filter",
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: List.generate(
                      filterList.length,
                          (index) {
                        return ListTile(
                          contentPadding: EdgeInsets.symmetric(
                              vertical: 10, horizontal: 0),
                          leading: ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: Image.network(
                                filterList[index]['image'],
                                width: 100,
                                height: 100,
                                fit: BoxFit.cover,
                              )),
                          title: Text(
                            filterList[index]['title'],
                            style: TextStyle(
                                fontSize: 20, fontWeight: FontWeight.bold),
                          ),
                          trailing: Text(
                            "${filterList[index]['price']}\$",
                            style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Colors.blue),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
