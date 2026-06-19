import 'package:court_booking2/pages/payment_method.dart';
import 'package:court_booking2/widgets/button.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class OrderSummary extends StatelessWidget {
  const OrderSummary({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
       backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          "Order Summary",
          style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.w600),
        ),
        automaticallyImplyLeading: false,
        centerTitle: true,
        elevation: 2,
        backgroundColor: Colors.white,
        shadowColor: Colors.black,
        surfaceTintColor: Colors.white,
      ),

      body: Padding(padding: EdgeInsetsGeometry.symmetric(
        horizontal: 30,
        vertical: 15,
      ),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: BorderRadius.circular(25),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Baskettball Court A", style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w600,
                  fontSize: 15,
                ),
                ),
                SizedBox(height: 5,),
                Text("Indoor || Air Conditioned",
                style: GoogleFonts.poppins(
                  color: Colors.grey.shade600,
                  fontSize: 12,
                ),
               ),
               SizedBox(height: 15,),
               Row(
                children: [
                  Icon(Icons.date_range_rounded),
                  SizedBox(width: 5),
                  Text("Date", style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w500,
                    color: Colors.grey.shade600,
                  ),
                  ),
                  Spacer(),
                  Text("Today, Apr 20", style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w600,
                  ),
                  )
                ],
               ),
               SizedBox(
                height: 20,
                child: Center(
                  child: Divider(
                    thickness: 1.5,
                    color: Colors.black ),
                ),
               ),
                Row(
                children: [
                  Icon(Icons.hourglass_bottom),
                  SizedBox(width: 5),
                  Text("Duration", style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w500,
                    color: Colors.grey.shade600,
                  ),
                  ),
                  Spacer(),
                  Text("2 Hours", style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w600,
                  ),
                  )
                ],
               ),

               //
                SizedBox(
                height: 20,
                child: Center(
                  child: Divider(
                    thickness: 1.5,
                    color: Colors.black ),
                ),
               ),
                Row(
                children: [
                  Icon(Icons.discount_rounded),
                  SizedBox(width: 5),
                  Text("Price per Hour", style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w500,
                    color: Colors.grey.shade600,
                  ),
                  ),
                  Spacer(),
                  Text("Rp. 50.000", style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w600,
                  ),
                  )
                ],
               ),
                SizedBox(
                  height: 20,
                ),
                Row(
                  children: [
                    Text("Subtotal (2 Hours)", style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w500,
                      color: Colors.grey.shade600,
                    )),
                    Spacer(),
                    Text("Today, April 2024", style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w600,
                    )),
                  ],
                ),
                SizedBox(
                  height: 20,
                ),
                Row(
                  children: [
                    Text("Service Fee", style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w500,
                      color: Colors.grey.shade600,
                    )),
                    Spacer(),
                    Text("Rp.5000", style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w600,
                    )),
                  ],
                ),
                SizedBox(
                  height: 20,
                ),
                Row(
                  children: [
                    Text("Total", style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w500,
                      color: Colors.grey.shade600,
                    )),
                    Spacer(),
                    Text("Rp. 50.000", style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w600,
                    )),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(
            height: 20,
          ),
          Container(
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: BorderRadius.circular(25),
            ),
            child: Row(
              children: [
                Icon(Icons.info),
                Expanded(child: Column(
                  children: [
                    Text("Booking Policy", style: 
                    GoogleFonts.poppins(
                      fontWeight: FontWeight.w600,
                    )),
                    SizedBox(height: 5,),
                    Text("Refund will be given if the cancellation is made 24 hours before the scheduled time. No refund will be provided for cancellations made within 24 hours of the scheduled time.",)
                  ],
                ))
              ],
            ),
            
          ),
          Spacer(),
          CustomButton(
            textButton: "Proceed to Payment",
            onPressedButton: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => PaymentMethod()));
            },
          )
        ],
        ),
      ),
    );
  }
}