import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'details.dart';

void main() {
  runApp(MaterialApp(home: MyApp()));
}

class MyApp extends StatefulWidget {
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  List data = [];
  bool isLoading = true;

  Future getData() async {
    try {
      var response = await http.get(
        Uri.parse("https://reqres.in/api/users?page=2"),
        headers: {"x-api-key": "reqres_4e7a8a73b0f647779bbae98563d77e6c"}, // ✅ key ঠিক আছে
      );

      if (response.statusCode == 200) {
        setState(() {
          var decode = jsonDecode(response.body);
          data = decode['data'];
          isLoading = false;
        });
      } else {
        print("Error: ${response.statusCode}");
      }
    } catch (e) {
      print("Something wrong: $e");
    }
  }

  @override
  void initState() {
    super.initState();
    getData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Users List"),
        backgroundColor: Colors.blue,
      ),
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: data.length,
              itemBuilder: (context, index) {
                return Card(
                  margin: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  child: ListTile(
                    leading: CircleAvatar(
                      radius: 30,
                      backgroundImage: NetworkImage(data[index]['avatar']),
                    ),
                    title: Text(
                      "${data[index]['first_name']} ${data[index]['last_name']}",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(data[index]['email']),
                    trailing: Text(
                      "ID: ${data[index]['id']}",
                      style: TextStyle(color: Colors.grey),
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DetailsPage(receivedData: data[index]),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
    );
  }
}