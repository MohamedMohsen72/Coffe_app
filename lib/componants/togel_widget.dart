import 'package:flutter/material.dart';

class TogelWidget extends StatefulWidget {
  const TogelWidget({super.key});

  @override
  State<TogelWidget> createState() => _TogelWidgetState();
}

class _TogelWidgetState extends State<TogelWidget> {
  bool isiced=false;
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(100),
        color: Colors.grey[300],
      ),
      child: Row(children: [
        _buildtogelselction('Hot', !isiced),
        _buildtogelselction('Iced', isiced),
      ]),
    );
  }

  Widget _buildtogelselction(label,selected) {
    return AnimatedContainer(
      curve: Curves.linear,
      duration: Duration(milliseconds: 400),
      child: GestureDetector(
        onTap: () {
          setState(() {
            isiced =label=='Iced';
          });
        },
        child: Padding(
          padding: const EdgeInsets.all(3.0),
          child: Container(
            width: 80,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(100),
              color:selected?Colors.white: Colors. grey[300],
            ),
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Center(child: Text(label)),
            ),
          ),
        ),
      ),
    );
  }
}
