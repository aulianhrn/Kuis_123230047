import 'package:flutter/material.dart';
import 'package:kuis_123230047/model/users.dart';
import 'package:kuis_123230047/screen/home_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool isLoggedIn = false;
  bool _isVisible = false;

  //Fungsi Login
  void _login() {
    if (_usernameController.text == user1.username && _passwordController.text == user1.password) {
      setState(() {
        isLoggedIn = true;
      });
      
      Navigator.pushReplacement(context,
        MaterialPageRoute(
          builder: (context) => HomePage(nama: user1.nama), 
        ),
      );
    } else {
      setState(() {
        isLoggedIn = false;
      });
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(isLoggedIn ? "Login Berhasil" : "Login Gagal! Mohon masukkan Username dan Password yang sesuai."),
        
        backgroundColor: isLoggedIn ? Colors.green : Colors.red,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: Center(
        child: Padding(
          padding: EdgeInsets.all(60),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            
            children: [
              Text("Log In",
                style: TextStyle(                  
                  fontSize: 60,
                  fontWeight: FontWeight.bold,
                  color: const Color.fromARGB(255, 255, 128, 171),
                )
              ),

              Text("Masukkan username dan password untuk login ",
                style: TextStyle(
                  fontSize: 15, 
                  color: Colors.grey
                ),
              ),

              SizedBox(height: 20),
              _usernameField(),
              SizedBox(height: 20),
              _passwordField(),
          
              SizedBox(height: 60),
              ElevatedButton(
                onPressed: _login, 

                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 255, 128, 171),
                  foregroundColor: Colors.white,
                  minimumSize: Size(double.infinity, 70),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(100)
                  )
                ),
                
                child: Text("Log In", 
                  style: TextStyle(
                    fontSize: 20,
                  ),
                )
              )
            ]
          ),
        ),
      ),
    );
  }

  Widget _usernameField() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(100),
        boxShadow: [
          BoxShadow(
            color: const Color.fromARGB(255, 214, 214, 214),
            blurRadius: 5,
          ),
        ],
      ),

      child: TextField(
        controller: _usernameController,
        decoration: InputDecoration(
          hintText: 'username',
          hintStyle: TextStyle(
            color: Colors.grey,
          ),

          prefixIcon: Padding(
            padding: EdgeInsets.only(left: 20, right: 10),
            child: Icon(Icons.person,
              color: Colors.grey,
            ),
          ),

          filled: true,
          fillColor: Colors.white,

          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(100),
            borderSide: BorderSide.none,
          ),

          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(100),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }


  Widget _passwordField() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(100),
        boxShadow: [
          BoxShadow(
            color: const Color.fromARGB(255, 214, 214, 214),
            blurRadius: 5,
          ),
        ],
      ),

      child: TextField(
        controller: _passwordController,
        obscureText: !_isVisible,
      
        decoration: InputDecoration(
          hintText: 'password',
          hintStyle: TextStyle(
            color: Colors.grey,
          ),

          prefixIcon: Padding(
            padding: EdgeInsets.only(left: 20, right: 10),
            child: Icon(Icons.lock, 
              color: Colors.grey,
            ),
          
          ),
          
          suffixIcon: Padding(
            padding: EdgeInsets.only(left: 20, right: 10),
            child: IconButton(
              icon: Icon(
                _isVisible? Icons.visibility : Icons.visibility_off,
                color: Colors.grey,
              ),
              onPressed: () {
                setState(() {
                  _isVisible = !_isVisible;
                });
              },
            ),
          ),
      
          filled: true,
          fillColor: Colors.white,
      
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(100),
            borderSide: BorderSide.none,
          ),
      
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(100),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}