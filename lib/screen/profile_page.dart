import 'package:flutter/material.dart';
import 'package:kuis_123230047/model/users.dart';
import 'package:kuis_123230047/screen/login_page.dart';

class ProfilePage extends StatelessWidget {
  final String nama;
  const ProfilePage({super.key, required this.nama});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Profile')),

      body: Center(
        child: Padding(
          padding: EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.account_circle, size: 100, color:const Color.fromARGB(255, 255, 128, 171)),
                  
                  Text(
                    user1.username,
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)
                  )
                ],
              ),
              
              SizedBox(height: 20),
              Text("Aulia Putri Naharani"),
              Text("123230047"),  
              Text("Hobby: Mendengarkan Music, Bermain Game")
            ],
          ),
        ),
      ),
    );
  }
}
