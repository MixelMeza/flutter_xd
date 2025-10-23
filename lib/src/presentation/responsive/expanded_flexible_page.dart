import 'package:app_ventas/src/presentation/widgets/CustomText.dart';
import 'package:flutter/material.dart';

class ExpandedFlexiblePage extends StatelessWidget {
  const ExpandedFlexiblePage({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: Colors.deepOrange[900],
      appBar: AppBar(
        title: const Text('Ejemplo Expanded & Flexible'),
        backgroundColor: Colors.deepOrange,
      ),
      body: Center(
        child: Container(
          width: width * 0.8,
          padding: EdgeInsets.symmetric(
            horizontal: width * 0.05,
            vertical: height * 0.04,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Barra de progreso', style: TextStyle(fontSize: width * 0.05, fontWeight: FontWeight.bold)),
              SizedBox(height: height * 0.02),
              Row(
                children: [
                  Expanded(
                    flex: 3,
                    child: Container(
                      height: height * 0.025,
                      decoration: BoxDecoration(
                        color: Colors.orange,
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                  SizedBox(width: width * 0.02),
                  Flexible(
                    flex: 1,
                    child: Container(
                      height: height * 0.025,
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: height * 0.04),
              Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: Card(
                      color: Colors.orange[100],
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      child: Stack(
                        children: [
                          Padding(
                            padding: EdgeInsets.all(width * 0.03),
                            child: Column(
                              children: [
                                Icon(Icons.star, color: Colors.orange, size: width * 0.08),
                                SizedBox(height: height * 0.01),
                                Text('Tarjeta 1', style: TextStyle(fontWeight: FontWeight.bold)),
                              ],
                            ),
                          ),
                          Positioned(
                            right: 8,
                            bottom: 8,
                            child: Container(
                              color: Colors.black.withOpacity(0.5),
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                              child: const Text('flex: 2', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(width: width * 0.02),
                  Flexible(
                    flex: 1,
                    child: Card(
                      color: Colors.orange[50],
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      child: Stack(
                        children: [
                          Padding(
                            padding: EdgeInsets.all(width * 0.03),
                            child: Column(
                              children: [
                                Icon(Icons.star_border, color: Colors.orange, size: width * 0.08),
                                SizedBox(height: height * 0.01),
                                Text('Tarjeta 2', style: TextStyle(fontWeight: FontWeight.bold)),
                              ],
                            ),
                          ),
                          Positioned(
                            right: 8,
                            bottom: 8,
                            child: Container(
                              color: Colors.black.withOpacity(0.5),
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                              child: const Text('flex: 1', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
