import 'package:flutter/material.dart';
import 'package:kuis_123230047/model/game_data.dart';
import 'package:kuis_123230047/screen/login_page.dart';

class DetailPage extends StatefulWidget {
  final int gameIndex;
  const DetailPage({super.key, required this.gameIndex});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Detail Produk')),


      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(
              gameList[widget.gameIndex].imageUrls[0],
              width: double.infinity,
              height: 300,
            ),
            
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    gameList[widget.gameIndex].name,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),
                  Text(
                    '${gameList[widget.gameIndex].price}',
                    style: const TextStyle(
                      fontSize: 20,
                      color: Colors.blue,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  const SizedBox(height: 16),
                  Text(
                    'Genre: ${gameList[widget.gameIndex].tags.join(", ")}', //ngilangin []
                    style: const TextStyle(fontSize: 14, color: Colors.grey),
                  ),

                  const SizedBox(height: 16),
                  const Text(
                    'Deskripsi:',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    gameList[widget.gameIndex].about,
                    style: const TextStyle(fontSize: 16),
                  ),

                  const SizedBox(height: 16),
                  Text("Release date: ${gameList[widget.gameIndex].releaseDate}"),
                  Text("Review Average: ${gameList[widget.gameIndex].reviewAverage}"),
                  Text("Review count: ${gameList[widget.gameIndex].reviewCount}"),

                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: (){
                      ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text("Downloaded"),
                        
                        backgroundColor: Colors.green,
                      ),
                    );
                    },

                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 255, 128, 171),
                      foregroundColor: Colors.white,
                      minimumSize: Size(double.infinity, 70),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)
                      )
                    ),
                  
                  child: Text("Download Now"))
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
