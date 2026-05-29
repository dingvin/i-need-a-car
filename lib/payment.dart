import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ineedacar/home_page.dart';
import 'package:ineedacar/car_detail.dart';
import 'package:ineedacar/payment_succes.dart';

class Payment extends StatefulWidget {
  final assetPath, carname, carprice;
  Payment({Key? key, this.assetPath, this.carname, this.carprice})
      : super(key: key);

  @override
  State<Payment> createState() => PaymentState();
}

class PaymentState extends State<Payment> {
  int? _radiobutton = 1;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
            backgroundColor: Colors.blue.shade900, title: Text('Car Details')),
        body: ListView(children: [
          SizedBox(height: 10.0),
          Padding(
              padding: EdgeInsets.only(left: 20.0),
              child: Text(
                'Payment Form',
                style: GoogleFonts.openSans(
                    color: Colors.black,
                    fontSize: 30,
                    fontWeight: FontWeight.bold),
              )),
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
          const SizedBox(
            height: 10,
          ),
          Padding(
            padding: EdgeInsets.only(left: 150.0),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Radio(
                        value: 1,
                        groupValue: _radiobutton,
                        onChanged: ((value) {
                          setState(() {
                            _radiobutton = value;
                          });
                        })),
                    const SizedBox(width: 10),
                    Text(
                      "Cash",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.only(left: 150.0),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Radio(
                        value: 2,
                        groupValue: _radiobutton,
                        onChanged: ((value) {
                          setState(() {
                            _radiobutton = value;
                          });
                        })),
                    const SizedBox(width: 10),
                    Text(
                      "E-Wallet",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.only(left: 150.0),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Radio(
                        value: 3,
                        groupValue: _radiobutton,
                        onChanged: ((value) {
                          setState(() {
                            _radiobutton = value;
                          });
                        })),
                    const SizedBox(width: 10),
                    Text(
                      "Bank",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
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
                      builder: (context) => PaymentSuccess()));
                },
                child: Text(
                  'Confirm',
                  style: GoogleFonts.openSans(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ),
        ]));
  }
}
