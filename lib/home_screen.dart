import 'package:day4_application_1/cart_screen.dart';
import 'package:day4_application_1/favorite_Screen.dart';
import 'package:day4_application_1/setting_screen.dart';
import 'package:day4_application_1/splash_screen.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  static String id = 'HomeScreen';
  List<AssetImage> images = [
    AssetImage('assets/images/image1.jpg'),
    AssetImage('assets/images/image3.jpg'),
    AssetImage('assets/images/image4.jpg'),
    AssetImage('assets/images/splash.jpg'),
  ];
  List<String> kinds = [
    'T-Shirt',
    'Jacket',
    'Suit',
    'Dress',
    'Model',
    'Dress',
    'Shirt',
    'Skirt',
    'Suit',
    'All',
  ];
  List<String> rate = [
    '(55)',
    '(32)',
    '(36)',
    '(69)',
    '(96)',
    '(57)',
    '(48)',
    '(84)',
    '(75)',
    '(99)',
  ];
  List<String> price = [
    '\$333',
    '\$400',
    '\$999',
    '\$1200',
    '\$3100',
    '\$270',
    '\$540',
    '\$220',
    '\$570',
    '\$1300',
  ];

  final searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.white),
      drawer: Drawer(
        child: ListView(
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: const Color.fromARGB(255, 246, 96, 76),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    backgroundImage: AssetImage('assets/images/image4.jpg'),
                    radius: 20,
                    // child:
                    // Image.asset('assets/images/image4.jpg',fit: BoxFit.fill,),
                  ),
                  Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: 'Name : Mazen Amen \n',
                          style: TextStyle(color: Colors.white),
                        ),
                        TextSpan(
                          text: 'Email : mazenamen@gmail.com\n',
                          style: TextStyle(color: Colors.white),
                        ),
                        TextSpan(
                          text: 'Tel : 01004013951',
                          style: TextStyle(color: Colors.white),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            ListTile(
              title: Text("Home"),
              leading: Icon(Icons.home_filled),
              trailing: Icon(Icons.arrow_back_ios),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => HomeScreen()),
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.shopping_cart),
              title: Text('Shops'),
              trailing: Icon(Icons.arrow_back_ios),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => CartScreen()),
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.favorite),
              title: Text('Favourite'),
              trailing: Icon(Icons.arrow_back_ios),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => FavoriteScreen()),
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.person),
              title: Text('Setting'),
              trailing: Icon(Icons.arrow_back_ios),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => SettingScreen()),
                );
              },
            ),
          ],
        ),
      ),
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(10),
                    width: 270,
                    height: 50,
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.search_rounded, color: Colors.red[300]),
                        SizedBox(width: 30),
                        Text(
                          'Find Your Product',
                          style: TextStyle(
                            color: Colors.red[300],
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: 40),
                  Expanded(
                    child: Container(
                      height: 50,
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.circular(5),
                      ),
                      child: Icon(Icons.notifications, color: Colors.red[300]),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),
              Image.asset('assets/images/photo.jpg'),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  GestureDetector(
                    onTap: () {},
                    child: Chip(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(25),
                      ),
                      backgroundColor: Colors.grey[200],
                      labelStyle: TextStyle(color: Colors.grey[500]),

                      label: Text('All'),
                    ),
                  ),
                  Chip(
                    backgroundColor: Colors.grey[200],
                    labelStyle: TextStyle(color: Colors.grey[500]),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                    label: Text('Category'),
                  ),
                  Chip(
                    backgroundColor: Colors.grey[200],
                    labelStyle: TextStyle(color: Colors.grey[500]),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                    label: Text('Top'),
                  ),
                  Chip(
                    backgroundColor: Colors.grey[200],
                    labelStyle: TextStyle(color: Colors.grey[500]),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                    label: Text('Recommended'),
                  ),
                ],
              ),
              SizedBox(height: 20),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Stack(
                          children: [
                            Container(
                              width: 150,
                              height: 230,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                image: DecorationImage(
                                  image: AssetImage('assets/images/image1.jpg'),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            Positioned(
                              right: 10,
                              top: 10,
                              child: CircleAvatar(
                                backgroundColor: Colors.white,
                                radius: 20,
                                child: Icon(Icons.favorite, color: Colors.red),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 10),
                        Text(
                          'T-shirt',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                        Row(
                          children: [
                            Icon(Icons.star, color: Colors.amber),
                            Text('(55)'),
                            SizedBox(width: 30),
                            Text(
                              '\$300',
                              style: TextStyle(
                                color: Colors.red,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    SizedBox(width: 20),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Stack(
                          children: [
                            Container(
                              width: 150,
                              height: 230,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                image: DecorationImage(
                                  image: AssetImage('assets/images/splash.jpg'),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            Positioned(
                              right: 10,
                              top: 10,
                              child: CircleAvatar(
                                backgroundColor: Colors.white,
                                radius: 20,
                                child: Icon(Icons.favorite, color: Colors.red),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 10),
                        Text(
                          'Jacket',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        Row(
                          children: [
                            Icon(Icons.star, color: Colors.amber),
                            Text('(666)'),
                            SizedBox(width: 30),
                            Text(
                              '\$100',
                              style: TextStyle(
                                color: Colors.red,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),

                    SizedBox(width: 20),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Stack(
                          children: [
                            Container(
                              width: 150,
                              height: 230,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                image: DecorationImage(
                                  image: AssetImage('assets/images/image3.jpg'),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            Positioned(
                              right: 10,
                              top: 10,
                              child: CircleAvatar(
                                backgroundColor: Colors.white,
                                radius: 20,
                                child: Icon(Icons.favorite, color: Colors.red),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 10),
                        Text(
                          'Child Jacket',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                        Row(
                          children: [
                            Icon(Icons.star, color: Colors.amber),
                            Text('(112)'),
                            SizedBox(width: 30),
                            Text(
                              '\$1200',
                              style: TextStyle(
                                color: Colors.red,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 40),
              Text(
                'Newest Products',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 40),
              SizedBox(
                width: 300,
                child: GridView.builder(
                  itemCount: images.length,
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 100,
                    crossAxisSpacing: 50,
                    childAspectRatio: 0.5,
                  ),
                  itemBuilder: (context, index) {
                    return Stack(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: ClipRRect(
                                  borderRadius: BorderRadiusGeometry.circular(
                                    10,
                                  ),
                                  child: Image(
                                    image: images[index],
                                    fit: BoxFit.cover,
                                    width: double.infinity,
                                  ),
                                ),
                              ),
                              SizedBox(height: 10),
                              Text(
                                kinds[index],
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: 5),
                              Row(
                                children: [
                                  Icon(Icons.star, color: Colors.amber),
                                  Text(rate[index]),
                                  SizedBox(width: 5),
                                  Text(
                                    price[index],
                                    style: TextStyle(
                                      color: Colors.red,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        Positioned(
                          right: 5,
                          top: 5,
                          child: CircleAvatar(
                            backgroundColor: Colors.white,
                            radius: 15,
                            child: Icon(Icons.favorite, color: Colors.red),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

//   final List<String> images = [
//     'assets/images/image1.jpg',
//     'assets/images/splash.jpg',
//     'assets/images/image3.jpg',
//     'assets/images/image4.jpg',
//   ];

//   HomeScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(
//           'Newest Products ',
//           style: TextStyle(fontWeight: FontWeight.bold),
//         ),
//       ),
//       body: Container(
//         padding: EdgeInsets.all(16),
//         child: GridView.builder(
//           gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//             crossAxisCount: 2,
//             mainAxisSpacing: 80,
//             crossAxisSpacing: 50,
//             childAspectRatio: 0.6,
//           ),
//           itemCount: images.length,
//           itemBuilder: (context, index) {
//             return Card(
//               child: Stack(
//                 children: [
//                   Container(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Expanded(
//                           child: ClipRRect(
//                             borderRadius: BorderRadius.circular(13),
//                             child: Image.asset(
//                               images[index],
//                               fit: BoxFit.cover,
//                               width: double.infinity,
//                             ),
//                           ),
//                         ),
                       
//                       ],
//                     ),
//                   ),

//                   Positioned(
//                     right: 10,
//                     top: 10,
//                     child: CircleAvatar(
//                       radius: 18,
//                       backgroundColor: Colors.white,
//                       child: Icon(Icons.favorite, color: Colors.red, size: 25),
//                     ),
//                   ),
//                   SizedBox(height: 20),
                  
//                 ],
//               ),
//             );
//           },
//         ),
//       ),
//     );
//   }
 









// // Container(
//                   //   width: double.infinity,
//                   //   clipBehavior: Clip.hardEdge,
//                   //   decoration: BoxDecoration(
//                   //     borderRadius: BorderRadius.circular(25),
//                   //     color: Colors.white,
//                   //   ),
//                   //   child: Image.asset(images[index], fit: BoxFit.fill),
//                   // ),
//                   // Positioned(
//                   //   right: 10,
//                   //   top: 10,
//                   //   child: CircleAvatar(
//                   //     radius: 16,
//                   //     backgroundColor: Colors.white,
//                   //     child: Icon(Icons.favorite, color: Colors.red, size: 30),
//                   //   ),
//                   // ),