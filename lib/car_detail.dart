import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ineedacar/home_page.dart';
import 'package:ineedacar/payment.dart';

class CarDetail extends StatefulWidget {
  final assetPath, carname, carprice;
  CarDetail({this.assetPath, this.carname, this.carprice});

  @override
  State<CarDetail> createState() => _CarDetailState();
}

class _CarDetailState extends State<CarDetail> {
  final List<String> data = [
    '1 Day',
    '3 Day',
    '1 Week',
    '1 Month',
  ];

  String? selectedValue;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          backgroundColor: Colors.blue.shade900, title: Text('Car Details')),
      body: ListView(
        children: [
          SizedBox(height: 10.0),
          Padding(
            padding: EdgeInsets.only(left: 20.0),
            child: Text(
              'Order Form',
              style: GoogleFonts.openSans(
                  color: Colors.black,
                  fontSize: 30,
                  fontWeight: FontWeight.bold),
            ),
          ),
          Divider(
            height: 15,
            thickness: 2,
          ),
          SizedBox(height: 15.0),
          Hero(
              tag: widget.assetPath,
              child: Image.asset(widget.assetPath,
                  height: 150.0, width: 100.0, fit: BoxFit.contain)),
          Divider(
            height: 15,
            thickness: 2,
          ),
          SizedBox(height: 10.0),
          Center(
            child: Padding(
              padding: EdgeInsets.only(left: 20.0),
              child: Text(
                'Car Name: ' + widget.carname,
                style: GoogleFonts.openSans(
                    color: Colors.black,
                    fontSize: 15,
                    fontWeight: FontWeight.bold),
              ),
            ),
          ),
          SizedBox(height: 10.0),
          Center(
            child: Padding(
              padding: EdgeInsets.only(left: 20.0),
              child: Text(
                'Car Price: ' + widget.carprice,
                style: GoogleFonts.openSans(
                    color: Colors.black,
                    fontSize: 15,
                    fontWeight: FontWeight.bold),
              ),
            ),
          ),
          // Upload KTP
          SizedBox(height: 20.0),
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10.0),
              child: TextField(
                decoration: InputDecoration(
                    hintText: 'Upload KTP anda',
                    labelText: 'Upload KTP',
                    prefixIcon: Icon(Icons.contact_mail_outlined),
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20))),
              ),
            ),
          ),
          // Upload SIM
          SizedBox(height: 20.0),
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10.0),
              child: TextField(
                decoration: InputDecoration(
                    hintText: 'Upload SIM anda',
                    labelText: 'Upload SIM',
                    prefixIcon: Icon(Icons.contact_mail_outlined),
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20))),
              ),
            ),
          ),
          Center(
            child: DropdownButton(
              hint: Text('Select Rental Days'),
              value: selectedValue,
              onChanged: (value) {
                setState(() {
                  selectedValue = value;
                });
              },
              items: data
                  .map((data) => DropdownMenuItem<String>(
                        value: data,
                        child: Text(
                          data,
                          style: const TextStyle(
                            fontSize: 14,
                          ),
                        ),
                      ))
                  .toList(),
            ),
          ),
          // Button Rent Car
          SizedBox(height: 20.0),
          Center(
            child: Container(
              width: MediaQuery.of(context).size.width - 50.0,
              height: 50.0,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                  backgroundColor: Colors.blue.shade900,
                ),
                onPressed: () {
                  Navigator.of(context).push(MaterialPageRoute(
                      builder: (context) => Payment(
                          assetPath: widget.assetPath,
                          carname: widget.carname,
                          carprice: widget.carprice)));
                },
                child: Text(
                  'Rent Car',
                  style: GoogleFonts.openSans(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
