import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ineedacar/car_detail.dart';
import 'package:ineedacar/model/hatchback_data.dart';

class HatchBackCategory extends StatelessWidget {
  const HatchBackCategory({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: EdgeInsets.fromLTRB(25, 10, 25, 0),
        child: GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 20,
              crossAxisSpacing: 10,
              childAspectRatio: 1),
          itemCount: 10,
          itemBuilder: (context, index) {
            return GestureDetector(
              onTap: () {
                Navigator.of(context).push(MaterialPageRoute(
                    builder: (context) => CarDetail(
                        assetPath: data[index]['image'],
                        carname: data[index]['name'],
                        carprice: data[index]['price'])));
              },
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Container(
                      width: double.maxFinite,
                      decoration: BoxDecoration(
                          color: Colors.grey.shade200,
                          borderRadius: BorderRadius.circular(10)),
                      child: Center(
                        child: Stack(
                          children: [Image.asset(data[index]['image'])],
                        ),
                      ),
                    ),
                  ),
                  Text(
                    data[index]['name'],
                    style: GoogleFonts.openSans(
                        color: Colors.black,
                        fontSize: 15,
                        fontWeight: FontWeight.bold),
                  ),
                  Text(data[index]['price'],
                      style: GoogleFonts.openSans(
                          color: Colors.black,
                          fontSize: 15,
                          fontWeight: FontWeight.bold)),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
