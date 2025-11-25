import 'package:flutter/material.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        margin: EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [_header(), _inputField(), ],
        ),
      ),
    );
  }
}

_header() {
  return Center(
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          "welcome login",
          style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
        ),
        Text("Enter your credinal to login !!"),
      ],
    ),
  );
}

_inputField() {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      TextField(
        decoration: InputDecoration(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18),
            borderSide: BorderSide.none,
          ),
          hintText: "UserName",
          fillColor: Colors.purple.withOpacity(0.1),
          filled: true,
          prefixIcon: Icon(Icons.person),
        ),
      ), SizedBox(height: 10,),
      TextField(
        decoration: InputDecoration(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18),
            borderSide: BorderSide.none,
          ),
          hintText: "Password",
          fillColor: Colors.purple.withOpacity(0.1),
          filled: true,
          prefixIcon: Icon(Icons.person),
        ),
      ), 
    ],
  );
}
