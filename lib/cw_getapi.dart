import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart';
class Cw_getapi extends StatefulWidget {
  const Cw_getapi({super.key});

  @override
  State<Cw_getapi> createState() => _Cw_getapiState();
}

class _Cw_getapiState extends State<Cw_getapi> {
  List<dynamic> data = [];
  Future<void> data_fetch() async {
    final api =  "https://raw.githubusercontent.com/ShahedAhmed894/Cw_getapi/refs/heads/main/Cww-getapi";
    final response = await get(Uri.parse(api));
    if(response.statusCode==200){
      setState(() {
        data=json.decode(response.body);
      });
    }
  }
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    data_fetch();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text("cw get api"),
      ),
      body:SingleChildScrollView(
        child: Column(
         children: List.generate(data.length, (index){
           return ListTile(
             title: Text(data[index]["user_id"]),
           );
         })
          ,
        ),
      ) ,
    );
  }
}
