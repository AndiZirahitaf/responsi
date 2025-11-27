import 'package:flutter/material.dart';
import 'package:responsi/detail.dart';
import 'package:responsi/login.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'api.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  Map<String, dynamic> data = {};
  String username = "";

  @override
  void initState() {
    super.initState();
    fetchRestaurants();
  }

  Future<void> fetchRestaurants() async {
    final restaurantsGet = await getRestaurants();
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      data = restaurantsGet;
      username = prefs.getString('username') ?? '';
    });
    print("restaurants: $data");
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginPage()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Halo, ${username}!"),
        backgroundColor: Colors.amber,
        actions: [
          IconButton(
            icon: Icon(Icons.favorite, color: Colors.white),
            onPressed: () {},
          ),
          // SizedBox(width: 10),
          IconButton(
            icon: Icon(Icons.logout, color: Colors.white),
            onPressed: logout,
          ),
          SizedBox(width: 10),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10.0),
        // List View
        child: ListView.builder(
          itemCount: data["restaurants"].length,
          itemBuilder: (context, index) {
            final restaurants = data["restaurants"][index];

            // Card
            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => Detail(id: restaurants["id"]),
                  ),
                );
              },
              child: Card(
                child: ListTile(
                  isThreeLine: true,
                  // Gambar
                  leading: SizedBox(
                    width: 60,
                    child: Container(
                      padding: EdgeInsets.only(top: 100),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(20)),
                      ),
                      child: Image.network(
                        "https://restaurant-api.dicoding.dev/images/small/${restaurants["pictureId"]}",
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            color: Colors.grey,
                            alignment: Alignment.center,
                            width: 60,
                            child: Text("Gambar tidak ada"),
                          );
                        },
                      ),
                    ),
                  ),
                  title: Text(
                    restaurants["name"],
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.location_on, size: 14),
                          SizedBox(width: 4),
                          Text(restaurants["city"]),
                        ],
                      ),
                      // SizedBox(height: 2),
                      Row(
                        children: [
                          Icon(Icons.star, color: Colors.amber, size: 14),
                          SizedBox(width: 4),
                          Text(restaurants["rating"].toString()),
                        ],
                      ),
                    ],
                  ),
                  trailing: Icon(Icons.arrow_forward_ios),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
