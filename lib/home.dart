import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fruits/colors.dart';
import 'package:fruits/model.dart';
import 'package:fruits/product_item.dart';

class Home extends StatefulWidget {
   Home({super.key});



  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {

  List<String> items = [
    "assets/banner/Slider 1.png",
    "assets/banner/Slider 2.png",
    "assets/banner/Slider 3.png",
  ];

  List<CategoryModel> category = [
    CategoryModel(name: 'Fruits', image: "assets/category/fruits.png"),
    CategoryModel(name: 'Milk & egg', image: 'assets/category/milk.png'),
    CategoryModel(name: 'Beverages', image: 'assets/category/vegss.png'),
    CategoryModel(name: 'Laundry', image: 'assets/category/clothes.png'),
    CategoryModel(name: 'Laundry', image: 'assets/category/clothes.png'),
  ];

  List<ProductModel> product = [
    ProductModel(name: 'Banana', image: "assets/fruits/banana.png", price: "3.99", rate: "4.8", rateCount: "(287)"),
    ProductModel(name: 'Pepper', image: 'assets/fruits/flfl.png', price: "2.99", rate: "4.8", rateCount: "287"),
    ProductModel(name: 'Orange', image: 'assets/fruits/orange.png', price: "3.99", rate: "4.8", rateCount: "287"),

  ];


  List basketList = [];

  void toggleSelection (ProductModel product) {
    setState(() {
      if(basketList.contains(product)) {
        basketList.remove(product);
      } else {
        basketList.add(product);
      }
    });
  }

  bool isSelected(ProductModel product) => basketList.contains(product);



  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        leading: SizedBox.shrink(),
        leadingWidth: 1,
        title: Row(
          children: [
            SvgPicture.asset('assets/icons/motor.svg'),
            SizedBox(width: 15,),
            Text('61 Hopper Street ..'),
            Icon(Icons.keyboard_arrow_down_outlined),
            Spacer(),
            SvgPicture.asset('assets/icons/Vector.svg'),
          ],
        ),
      ),

      body: Column(
        children: [

          CarouselSlider.builder(
            itemCount: items.length,
            itemBuilder: (BuildContext context, int itemIndex, int pageViewIndex) =>
                Image.asset(items[itemIndex]),
            options: CarouselOptions(
              height: 170,
              aspectRatio: 1,
              viewportFraction: 0.8,
              initialPage: 0,
              autoPlay: true,
              autoPlayInterval: Duration(seconds: 3),
              autoPlayAnimationDuration: Duration(seconds: 3),
              autoPlayCurve: Curves.linearToEaseOut,
              enlargeCenterPage: true,


              scrollDirection: Axis.horizontal,
            ),
          ),

          SizedBox(height: 10,),

          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children:
                List.generate(category.length ,(itemIndex){
                  return Padding(
                      padding: EdgeInsets.all( 8.0),
                  child: Column(
                    children: [
                      Container(
            
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.grey.shade200,
            
                        ),
                        width: 70,
                        height: 70,
                        child: Image.asset( category[itemIndex].image,width: 70,),
                      ),
                      SizedBox(height: 15,),
                      Text(category[itemIndex].name, style: TextStyle(fontSize: 14,fontWeight: FontWeight.bold),),
                    ],
                  ),
                  );
                }
            ),
            ),
          ),

          SizedBox(height: 10,),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal:20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
              Text('Fruits',style: TextStyle(fontWeight: FontWeight.bold,fontSize: 15),),
                Text('See all',style: TextStyle(fontWeight: FontWeight.bold,fontSize: 12,color: AppColor.primary),)

            ],),
          ),


          SizedBox(height: 20),

          /// products
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Row(
                children: List.generate(
                    product.length,
                        (index) {
                      final item = product[index];
                      return ProductItem(
                        image: item.image,
                        name: item.name,
                        rate: item.rate,
                        rateCount: item.rateCount,
                        price: item.price,
                        onTap: () => toggleSelection(item),
                        icon: isSelected(item) ? Icon(CupertinoIcons.delete, color: Colors.red.shade900,size: 15)  : Icon(Icons.add),
                      );
                    }),
              ),
            ),
          ),
          SizedBox(height: 20),

          /// cart widget
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15.0),
            child: Container(
              width: double.infinity,
              height: 77,
              decoration: BoxDecoration(
                color: AppColor.primary,
                borderRadius: BorderRadius.circular(7),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Row(
                  children: [
                    SizedBox(
                      width: 190,
                      child: ListView.builder(
                          itemCount: basketList.length,
                          scrollDirection: Axis.horizontal,
                          itemBuilder: (context , index) {
                            return Padding(
                              padding: const EdgeInsets.only(left: 4.0),
                              child: Container(
                                width: 50,
                                height: 50,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  shape: BoxShape.circle,
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Image.asset(basketList[index].image),
                                ),
                              ),
                            );
                          }
                      ),
                    ),
                    Container(
                      width: 2,
                      height: 40,
                      color: Colors.white,
                    ),
                    SizedBox(width: 10),
                    Text("View Basket",style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 15
                    )),
                    SizedBox(width: 10),
                    Badge(
                      backgroundColor: Colors.red,
                      label: Text( basketList.length.toString() ,style: TextStyle(fontSize: 13)),
                      largeSize: 13,
                      child: SvgPicture.asset("assets/icons/Vector.svg",color: Colors.white),
                    ),
                    SizedBox(width: 10),
                  ],
                ),
              ),
            ),
          ),

          SizedBox(height: 60),
        ],
      )
    );
  }
}
