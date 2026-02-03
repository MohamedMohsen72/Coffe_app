import 'package:flutter/material.dart';

class QtyWidget extends StatefulWidget {
  const QtyWidget({super.key});

  @override
  State<QtyWidget> createState() => _QtyWidgetState();
}

class _QtyWidgetState extends State<QtyWidget> {
  int namber = 1;
  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      shape: RoundedSuperellipseBorder(
        borderRadius: BorderRadiusGeometry.circular(100),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10,horizontal: 20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            GestureDetector(
              onTap: () {
                setState(() {
                  if(namber>1){
                    namber--;
                  }
                });
              },              child: Text(
                '-',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
            ),
             Text(
               namber .toString(),
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),

            GestureDetector(
              onTap: () {
                setState(() {
                  namber++;
                });
              },
              child: Text(
                '+',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
