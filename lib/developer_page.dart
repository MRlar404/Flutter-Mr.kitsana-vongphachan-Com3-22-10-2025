import 'package:flutter/material.dart';
import 'package:mrlar505/app_drawer.dart';

class DeveloperPage extends StatelessWidget {
  final String title;
  const DeveloperPage({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
  const String developerImageUrl = 'https://media.discordapp.net/attachments/1286330692178804758/1429851387663220880/IMG_20251020_221740.jpg?ex=68f7a460&is=68f652e0&hm=9a2ff35f1c2582afc12dba758265d89940c6c46da3f295b2ccee33ab10bc0291&=&format=webp&width=481&height=720';
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
      ),
      drawer: const AppDrawer(),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              ClipRRect(
                borderRadius: BorderRadius.circular(12.0), 
                child: Image.network(
                  developerImageUrl,
                  width: 240,
                  height: 240,
                  fit: BoxFit.cover,
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return const SizedBox(
                      width: 120,
                      height: 120,
                      child: Center(
                        child: CircularProgressIndicator(),
                      ),
                    );
                  },
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      width: 120,
                      height: 120,
                      decoration: BoxDecoration(
                        color: Colors.red[100],
                        borderRadius: BorderRadius.circular(12.0),
                      ),
                      child: const Icon(
                        Icons.image_not_supported,
                        size: 60,
                        color: Colors.red,
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 20),
              
              // ຂໍ້ມູນສ່ວນຕົວ
              const Text(
                'ຊື່ ແລະ ນາມສະກຸນ: ທ.ກິດສະໜາ ວົງພະຈັນ',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  const Icon(Icons.email, color: Colors.red),
                  const SizedBox(width: 10),
                  const Text('Email: Larklao2@gmail.com'),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  const Icon(Icons.phone, color: Colors.green),
                  const SizedBox(width: 10),
                  const Text('ເບີ: 2059720108'),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
