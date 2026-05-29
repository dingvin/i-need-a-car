import 'package:flutter/material.dart';

import 'package:ineedacar/categorypage/hatchback_category.dart';
import 'package:ineedacar/categorypage/sedan_category.dart';
import 'package:ineedacar/categorypage/mpv_category.dart';
import 'package:ineedacar/categorypage/suv_category.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  TextEditingController? _textEditingController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: DefaultTabController(
        length: 4,
        child: Scaffold(
          appBar: AppBar(
            backgroundColor: Colors.blue.shade900,
            title: Container(
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(25)),
                child: SizedBox(
                  width: 600,
                  height: 35,
                  child: TextField(
                    controller: _textEditingController,
                    decoration: InputDecoration(
                        border: InputBorder.none,
                        prefixIcon: Icon(Icons.search),
                        errorBorder: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        contentPadding: EdgeInsets.all(2),
                        hintText: 'Find your preferred cars...',
                        hintStyle: TextStyle(
                          color: Colors.grey,
                          fontSize: 13,
                        )),
                  ),
                )),
            bottom: TabBar(indicatorColor: Colors.black, tabs: <Widget>[
              Tab(
                text: 'SUV',
              ),
              Tab(
                text: 'MPV',
              ),
              Tab(
                text: 'Sedan',
              ),
              Tab(
                text: 'Hatchback',
              )
            ]),
          ),
          body: TabBarView(children: <Widget>[
            SUVCategory(),
            MPVCategory(),
            SedanCategory(),
            HatchBackCategory(),
          ]),
        ),
      ),
    );
  }
}
