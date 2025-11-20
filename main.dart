import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tugas 4 Profil & Katalog',
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  final List<Map<String, String>> products = [
    {
      'name': 'DAY Coconut',
      'image': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT48Co4rqEgI5bv6X2Jh_32izSzDZlX-P8exg&s',
    },
    {
      'name': 'DAY Cargo',
      'image': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR32WpDJmxaBxugvvBRWsu6cChrIqpYz3n6IA&s',
    },
    {
      'name': 'DAY Logistics',
      'image': 'https://www.transportify.com.ph/wp-content/uploads/sites/5/2017/08/freight-logistics-and-cargo-delivery-services-packaging-tips.jpg',
    },
    {
      'name': 'DAY Express Super',
      'image': 'https://www.odtap.com/wp-content/uploads/2019/03/delivery.png',
    },
    {
      'name': 'DAY Internasional Service',
      'image': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSEdzw7622581mCWF_Fw7JVZDTnVVQUO8pYVA&s',
    },
    {
      'name': 'DAY ECO Delivery',
      'image': 'https://st3.depositphotos.com/2247023/36217/v/1600/depositphotos_362172346-stock-illustration-concept-online-service-delivery-of.jpg',
    },
    {
      'name': 'DAY Frozen Delivery',
      'image': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTra4mESwOFZHwOwOVigL-RyLNjW0fn7RW2rA&s',
    },
    {
      'name': 'DAY Fruits Delivery',
      'image': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTAqyHkue-oS3cwAQN4bDjFz5s_dj0xm56ViA&s',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final crossAxisCount = screenWidth < 600 ? 2 : 4;

    return Scaffold(
      backgroundColor: Color(0xFFF6F0F6),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 20),
              Text(
                'Ekspedisi Terpercaya',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10),
              CircleAvatar(
                radius: 50,
                backgroundImage: NetworkImage(
                  'https://connecting-leader.com/wp-content/uploads/2024/05/bisnis-ekspedisi-dan-peluangnya.png',
                ),
              ),
              SizedBox(height: 10),
              Text(
                'DAY Express',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
              ),
              Text(
                'Connecting Everyone',
                style: TextStyle(fontSize: 14, color: Colors.grey[700]),
              ),
              SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: GridView.count(
                  crossAxisCount: crossAxisCount,
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.7,
                  children: products.map((product) {
                    return Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.2),
                            blurRadius: 5,
                            offset: Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          Expanded(
                            child: ClipRRect(
                              borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
                              child: Image.network(
                                product['image']!,
                                fit: BoxFit.cover,
                                width: double.infinity,
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text(
                              product['name']!,
                              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ),
              ),
              SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
