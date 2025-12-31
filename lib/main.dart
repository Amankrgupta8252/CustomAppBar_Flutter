import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(

        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const ButtomNavbar (),

    );
  }
}

class ButtomNavbar extends StatelessWidget {
  const ButtomNavbar({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(length: 2, child: Scaffold(
      body: TabBarView(children: [
        _CustomAppBarDemo(),
        _SecondPage()
      ]),

      bottomNavigationBar: const TabBar(
        tabs: [
          Tab(text: 'First Page',),
          Tab(text: 'Second Page',)
        ],
      ),
    ),

    );
  }
}


class _CustomAppBarDemo extends StatelessWidget {
  const _CustomAppBarDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // leading: IconButton(onPressed: () {}, icon: const Icon(Icons.menu)),
        title: const Row(
          children: [
            Icon(Icons.man, size: 28,),
            SizedBox(width: 8,),
            Expanded(child: Text("Aman Gupta",overflow: TextOverflow.ellipsis, ))
          ],
        ),
        centerTitle: false,
        elevation: 0,
        backgroundColor: Color(0xff7f6464),
        foregroundColor: Color(0xffffffff),
        actionsPadding: EdgeInsets.only(right: 16),
        actions: [

          IconButton(onPressed: () {}, icon: Icon(Icons.computer),),
          SizedBox(width: 16, height: 8,),

          IconButton(onPressed: () {}, icon: Icon(Icons.date_range)),
          SizedBox(width: 16, height: 8,),

          IconButton(onPressed: (){}, icon: Icon(Icons.search)),
          // SizedBox(width: 8, height: 8,),


          // Text("Login", style: TextStyle(fontWeight: FontWeight.bold),)
        ],

      ),

      drawer: Drawer(
        width: 200,
        child:
        TextButton(onPressed: () {}, child: Text('Click me'),
        ),
      ),
      body: const Center(child: Text("Flutter Developer", style: TextStyle(fontWeight: FontWeight.bold),),),
    );
  }
}

class _SecondPage extends StatelessWidget {
  const _SecondPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // title: const


        title: const Center(child: Text('This is Second Page'),),
        // title: const Center(child: Text('This is Second Page'),),
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.emoji_food_beverage))
        ],
        backgroundColor: Color(0xff093222),
        foregroundColor: Color(0xffffffff),
        // elevation: 6,
      ),
      body: TextButton(
          onPressed: () {}, child: Text("Welcome In second Page", style: TextStyle(fontWeight: FontWeight.bold),),
      ),

    );
  }
}
