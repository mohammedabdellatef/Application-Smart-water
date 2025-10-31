import 'dart:math';

import 'package:flutter/material.dart';

class CategryCard extends StatelessWidget {
  const CategryCard({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.amber,
      centerTitle:true,
      
      title: Text("Setting"),),

      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16),

        child: Container(
          child: Column(
            children: [
              Container(
                 child: Row(
                  children: [
                    Icon(Icons.account_box),
                    Text(
                      "Account",
                      style: TextStyle(fontSize: 16, color: Colors.black),
                    ),
                  ],
                ),
              ),

              Container(
                child: Row(
                  children: [Icon(Icons.account_box), Text("Account")],
                ),
              ),

              Container(
                child: Row(
                  children: [
                    Icon(Icons.account_box),
                    Text("Account", style: TextStyle(color: Colors.black)),
                  ],
                ),
              ),

              Container(
                child: Row(
                  children: [Icon(Icons.account_box),
                  
                   Text("Account")],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
