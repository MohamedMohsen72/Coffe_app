import 'package:coffe_app/componants/qty_widget.dart';
import 'package:coffe_app/componants/togel_widget.dart';
import 'package:coffe_app/model/drink_model.dart';
import 'package:coffe_app/model/icons_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_svg/flutter_svg.dart';

class DrinkDetails extends StatefulWidget {
  const DrinkDetails({super.key});

  @override
  State<DrinkDetails> createState() => _DrinkDetailsState();
}

class _DrinkDetailsState extends State<DrinkDetails> {
  final PageController _controller = PageController(viewportFraction: 0.50);
  double _CurrnetPage = 0;
  int selectindex=0;
  @override
  void initState() {
    _controller.addListener(() {
      setState(() {
        _CurrnetPage = _controller.page ?? 1;
      });
    });
    super.initState();
  }

  final drinks = DrinkModel.drink;
  final icons = IconsModel.image;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Stack(
            children: [
              Positioned(
                right: 20,
                left: 20,
                top: 80,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          drinks[_CurrnetPage.round()].name,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 17,
                          ),
                        ),
                        Text(
                          drinks[_CurrnetPage.round()].description,
                          maxLines: 1,
                          style: TextStyle(
                            fontWeight: FontWeight.normal,
                            color: Colors.grey,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    Text(
                      drinks[_CurrnetPage.round()].salary,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 19,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          PageView.builder(
            controller: _controller,
            scrollDirection: Axis.horizontal,
            itemCount: drinks.length,
            itemBuilder: (context, index) {
              final scale = 1 - (_CurrnetPage - index).abs() * 1;
              final translaty = 1 - (_CurrnetPage - index).abs() * 150;
              return Transform.translate(
                offset: Offset(1, translaty),
                child: Transform.scale(
                  scale: scale.clamp(0.5, 1),
                  child: Column(
                    children: [
                      Stack(
                        children: [
                          Image.asset(
                            drinks[index].image,
                            height: 800,
                            fit: BoxFit.contain,
                          ),
                          Positioned(
                            child: Container(
                              width: 70,
                              height: 20,

                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(100),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey.shade900,
                                    blurRadius: 82,
                                    spreadRadius: 10,
                                  ),
                                ],
                              ),
                            ),
                            left: 0,
                            bottom: 228,
                            right: 0,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
          Positioned(
            left: 20,
            right: 20,
            bottom: 110,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(icons.length, (index) {
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectindex=index;
                      });
                    },
                    child: Column(
                      children: [
                        Container(
                          padding: EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                           color: selectindex==index? Colors.orange: Colors.white,
                            border: Border.all(color: Colors.black38),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(4.0),
                            child: SvgPicture.asset(icons[index].icon,color:  selectindex==index? Colors.white:Colors.black,),
                          )
                          // color:  selectindex==index? Colors.white:Colors.black,

                        ),
                        Text(icons[index].name)
                      ],
                    ),
                  );
                }),
              ),
            ),
          ),
          Positioned(
              left: 20,
              right: 20,
              bottom: 40,
              child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TogelWidget(),
                  Gap(10),
                  Expanded(child: QtyWidget())
                ],
              ))
        ],
      ),
    );
  }
}
