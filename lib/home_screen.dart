import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Newest Products ')),
      body: Container(
        padding: EdgeInsets.all(16),
        child: GridView.count(
          crossAxisCount: 2,
          mainAxisSpacing: 30,
          crossAxisSpacing: 20,
          childAspectRatio: 0.7,
          children: List.generate(4, (index) {
            return Card(
              child: Stack(
                children: [
                  Container(
                    clipBehavior: Clip.hardEdge,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Image.asset(
                      'assets/images/splash.jpg',
                      fit: BoxFit.fill,
                    ),
                  ),
                  Positioned(right: 20,top: 10,
                    child: CircleAvatar())
                ],
              ),
            );
          }),
        ),
      ),
    );
  }
}

// Container(
//         padding: EdgeInsets.all(16),
//         child: Column(
//           children: [
//             Stack(
//               children: [
//                 Container(
//                   width: double.infinity,
//                   height: 200,
//                   decoration: BoxDecoration(
//                     color: Colors.grey[300],
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                   child: Icon(Icons.image, size: 90, color: Colors.grey[600]),
//                 ),
//                 Positioned(right: 10,top: 10,
//                   child: Container(
//                     padding: EdgeInsets.all(8),
//                     decoration: BoxDecoration(
//                       color: Colors.black54,
//                       borderRadius: BorderRadius.circular(5),
//                     ),
//                     child: (Text('Item ${index+1}', style: TextStyle(color: Colors.white))),
//                   ),
//                 ),Positioned(left: 10,top: 10,
//                   child: Container(
//                     padding: EdgeInsets.all(8),
//                     decoration: BoxDecoration(
//                       color: Colors.black54,
//                       borderRadius: BorderRadius.circular(5),
//                     ),
//                     child: (Text('Item${index+1}', style: TextStyle(color: Colors.white))),
//                   ),
//                 ),Positioned(bottom: 10,left: 10,
//                   child: Container(
//                     padding: EdgeInsets.all(8),
//                     decoration: BoxDecoration(
//                       color: Colors.black54,
//                       borderRadius: BorderRadius.circular(5),
//                     ),
//                     child: (Text('Item${index+1}', style: TextStyle(color: Colors.white))),
//                   ),
//                 ),
//                 Positioned(bottom: 10,right: 10,
//                   child: Container(
//                     padding: EdgeInsets.all(8),
//                     decoration: BoxDecoration(
//                       color: Colors.black54,
//                       borderRadius: BorderRadius.circular(5),
//                     ),
//                     child: (Text('Item${index+1}', style: TextStyle(color: Colors.white))),
//                   ),
//                 ),
//               ],
//             ),
