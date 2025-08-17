import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  static String id = 'CartScreen';

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  int activeIndex = 0;
  List<String> images = [
    'assets/images/image1.jpg',
    'assets/images/splash.jpg',
    'assets/images/image6.jpg',
    'assets/images/image3.jpg',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(
          child: Text(
            'Product Overview',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CarouselSlider.builder(
              options: CarouselOptions(
                height: 350,
                disableCenter: false,
                autoPlay: true,
                enableInfiniteScroll: false,
                // reverse: true,
                autoPlayInterval: Duration(seconds: 2),
                enlargeCenterPage: true,
                enlargeStrategy: CenterPageEnlargeStrategy.height,
                onPageChanged: (index, reason) =>
                    setState(() => activeIndex = index),
              ),
              itemCount: images.length,
              itemBuilder: (context, index, realIndex) {
                final image = images[index];
                return buildImage(image, index);
              },
            ),
            SizedBox(height: 20),
            Center(child: buildIndicator()),
            SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: Text(
                    textAlign: TextAlign.start,
                    'T-Shirt',
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 30,
                    ),
                  ),
                ),
                Text(
                  '\$300.00',
                  style: TextStyle(
                    color: const Color.fromARGB(233, 232, 71, 12),
                    fontWeight: FontWeight.bold,
                    fontSize: 25,
                  ),
                ),
              ],
            ),
            Text(
              textAlign: TextAlign.start,
              'T-Shirt Child',
              style: TextStyle(color: Colors.grey[600], fontSize: 17),
            ),
            Row(
              children: [
                Icon(Icons.star, color: Colors.amber, size: 40),
                SizedBox(width: 5),
                Icon(Icons.star, color: Colors.amber, size: 40),
                SizedBox(width: 5),
                Icon(Icons.star, color: Colors.amber, size: 40),
                SizedBox(width: 5),
                Icon(Icons.star, color: Colors.grey, size: 40),
                SizedBox(width: 5),
                Icon(Icons.star, color: Colors.grey, size: 40),
              ],
            ),
            Text(
              'Loerm Ipsum is simply dummy of the printing and type setting ',
              style: TextStyle(color: Colors.grey[600], fontSize: 17),
            ),SizedBox(height: 20,),
            Expanded(
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: Colors.grey[300],
                    child: Icon(
                      Icons.shopping_cart,
                      size: 25,
                      color: const Color.fromARGB(233, 232, 71, 12),
                    ),
                  ),
                  SizedBox(width: 40),
                  Expanded(
                    child: Container(height: 60,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color.fromARGB(233, 243, 105, 105),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadiusGeometry.circular(15),
                          ),
                        ),
                        onPressed: () {},
                        child: Text(
                          'Buy Now',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 18
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildImage(String image, int index) => Container(
    clipBehavior: Clip.hardEdge,
    decoration: BoxDecoration(
      color: Colors.grey,
      borderRadius: BorderRadius.circular(30),
    ),
    child: Image.asset(images[index], fit: BoxFit.cover),
  );
  Widget buildIndicator() => AnimatedSmoothIndicator(
    activeIndex: activeIndex,
    count: images.length,
    effect: SlideEffect(
      dotWidth: 15,
      dotHeight: 15,
      dotColor: Colors.grey,

      activeDotColor: Colors.redAccent,
    ),
  );
}
