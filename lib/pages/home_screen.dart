import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {
  int selectedIndex = 1;
  late TabController tabController;
  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    tabController.dispose();
    super.dispose();
  }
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
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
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
            _buildListView(),
          ],
        ),
      ),
    );
  }

  _buildListView() {
    return SingleChildScrollView(
      scrollDirection: Axis.vertical,
      child: Column(children: [_buildTabView()]),
    );
  }

  _buildTabView() {
    return Container(
      height: 45.0,
      margin: const EdgeInsets.only(top: 50),
      width: MediaQuery.of(context).size.width * 0.5,
      child: TabBar(
        tabs: tabs,
        dividerColor: Colors.transparent,
        controller: tabController,
        indicatorColor: Colors.black,
        labelColor: Colors.black,
        unselectedLabelColor: Colors.transparent,
        labelStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        unselectedLabelStyle: TextStyle(fontSize: 14),
      ),
    );
  }

  _buildListViewTab() {
    return Container(
      height: 30.0,
      margin: const EdgeInsets.only(top: 50, left: 20),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: selectedIndex == 0 ? Colors.black45 : Colors.white,
            width: 1,
          ),
        ),
      ),
      child: Row(mainAxisAlignment: MainAxisAlignment.start, children: tabs),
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
