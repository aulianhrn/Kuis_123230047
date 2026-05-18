import 'package:flutter/material.dart';
import 'package:kuis_123230047/model/game_data.dart';
import 'package:kuis_123230047/model/users.dart';
import 'package:kuis_123230047/screen/detail_page.dart';
import 'package:kuis_123230047/screen/login_page.dart';
import 'package:kuis_123230047/screen/profile_page.dart';

class HomePage extends StatefulWidget {
  final String nama;
  const HomePage({super.key, required this.nama});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text('Home Page'),
        backgroundColor: const Color.fromARGB(255, 255, 128, 171),
        actions: [
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ProfilePage(nama: user1.nama)
                ),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => LoginPage()),
                (route) => false,
              );
            },
          ),
        ],
      ),

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 30,),
          Text("Welcome, ${widget.nama}!", 
            textAlign: TextAlign.start,
          ),
          SizedBox(height: 30),
          Expanded(
            child: ListView.builder(
            itemCount: gameList.length,
            itemBuilder: (context, index) {
              return GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => DetailPage(gameIndex: index),
                    ),
                  );
                },
          
                child: ListTile(
                  title: Text(gameList[index].name),
                  subtitle: Text('Rp ${gameList[index].price}'),
                  leading: Image.network(
                    gameList[index].imageUrls[0],
                    width: 50,
                    height: 50,
                    fit: BoxFit.cover,
                  ),
                  trailing: Icon(Icons.arrow_forward_ios, color: Colors.black54),
                ),
              );
            },
          ),
          )
        ],
      ),
    );
  }
}