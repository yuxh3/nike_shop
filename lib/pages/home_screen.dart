import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with TickerProviderStateMixin {
  int selectedIndex = 1;
  List<Widget> tabs = [
    Text("男子", style: TextStyle(fontSize: 12, color: Colors.black)),
    Text("女子", style: TextStyle(fontSize: 12, color: Colors.black)),
    Text("儿童", style: TextStyle(fontSize: 12, color: Colors.black)),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: selectedIndex == 0 ? Colors.white : Colors.grey[900],
      body: Container(
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  width: 88.0,
                  height: 30.0,
                  margin: const EdgeInsets.only(top: 50, left: 20),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    color: selectedIndex == 0 ? Colors.black12 : Colors.black,
                  ),
                  child: Row(children: [_buildLeftLogon()]),
                ),
                Expanded(child: _buildSearchBar()),
              ],
            ),
            SizedBox(height: 10),
            TabBar(
              tabs: tabs,
              controller: TabController(length: 3, vsync: this),
              indicatorColor: selectedIndex == 0 ? Colors.black45 : Colors.white,
              unselectedLabelColor:
                  selectedIndex == 0 ? Colors.black : Colors.white,
              labelStyle: TextStyle(fontSize: 12),
              onTap: (index) {
              },
            ),
          ],
        ),
      ),
    );
  }

  _buildSearchBar() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        GestureDetector(
          onTap: () {},
          child: Container(
            height: 30.0,
            width: 150.0,
            margin: const EdgeInsets.only(top: 50, right: 20),
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              color: selectedIndex == 0 ? Colors.white : Colors.black45,
              border: Border.all(
                color: selectedIndex == 0 ? Colors.grey : Colors.white,
                width: 1,
              ),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.search,
                  color: selectedIndex == 0 ? Colors.black : Colors.white,
                ),
                SizedBox(width: 10),
                Text(
                  "搜索你想要的产品",
                  style: TextStyle(
                    color: selectedIndex == 0 ? Colors.black45 : Colors.white,
                    fontSize: 10,
                  ),
                ),
              ],
            ),
          ),
        ),
        GestureDetector(
          onTap: () {},
          child: Container(
            width: 50.0,
            margin: const EdgeInsets.only(top: 50, right: 20),
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              border: Border.all(
                color: selectedIndex == 0 ? Colors.grey : Colors.black45,
                width: 1,
              ),
              color: selectedIndex == 0 ? Colors.white : Colors.black45,
            ),
            child: Icon(
              Icons.mail,
              color: selectedIndex == 0 ? Colors.black45 : Colors.white,
            ),
          ),
        ),
      ],
    );
  }

  _buildLeftLogon() {
    return Row(
      children: [
        GestureDetector(
          onTap: () {
            setState(() {
              selectedIndex = 0;
            });
          },
          child: Container(
            width: 40.0,
            margin: const EdgeInsets.all(2),
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              color: selectedIndex == 0 ? Colors.white : Colors.transparent,
            ),
            child: Image.asset(
              "assets/images/nike.webp",
              width: 25,
              height: 25,
              color: selectedIndex == 0 ? Colors.black87 : Colors.grey,
            ),
          ),
        ),
        GestureDetector(
          onTap: () {
            setState(() {
              selectedIndex = 1;
            });
          },
          child: Container(
            width: 40.0,
            margin: const EdgeInsets.all(2),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              color: selectedIndex == 0 ? Colors.transparent : Colors.grey[900],
            ),
            child: Image.asset(
              "assets/images/jordan.png",
              width: 30,
              height: 30,
              color: selectedIndex == 0 ? Colors.black87 : Colors.white,
            ),
          ),
        ),
      ],
    );
  }
}
