import 'package:flutter/material.dart';
import 'api.dart';

class Detail extends StatefulWidget {
  final String id;
  const Detail({super.key, required this.id});

  @override
  State<Detail> createState() => _DetailState();
}

class _DetailState extends State<Detail> {
  Map<String, dynamic> data = {};

  @override
  void initState() {
    super.initState();
    fetchRestaurantDetail();
  }

  Future<void> fetchRestaurantDetail() async {
    final restaurantDetailGet = await getRestaurantDetail(widget.id);

    setState(() {
      data = restaurantDetailGet;
    });
    print("restaurant detail: $data");
  }

  @override
  Widget build(BuildContext context) {
    final restaurant = data["restaurant"];
    return Scaffold(
      appBar: AppBar(
        title: Text(restaurant["name"]),
        backgroundColor: Colors.orange,
        actions: [
          IconButton(
            color: Colors.white,
            icon: Icon(
              isFavorite ? Icons.favorite : Icons.favorite_border,
              color: Colors.red,
              size: 30,
            ),
            onPressed: () {
              setState(() {
                isFavorite = !isFavorite;
              });
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text("Berhasil Menyimpan ${restaurant["name"]}"),
                  backgroundColor: Colors.green,
                ),
              );
            },
          ),
        ],
        // foregroundColor: Colors.b,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.network(
              "https://restaurant-api.dicoding.dev/images/small/${restaurant["pictureId"]}",
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  color: Colors.grey,
                  alignment: Alignment.center,
                  width: double.infinity,
                  height: 350,
                  child: Text("Gambar tidak ada"),
                );
              },
            ),

            Padding(
              padding: const EdgeInsets.all(15.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        restaurant["name"],
                        style: TextStyle(
                          fontSize: 23,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      Chip(
                        label: Row(
                          children: [
                            Icon(Icons.star, color: Colors.amber, size: 14),
                            SizedBox(width: 4),
                            Text(restaurant["rating"].toString()),
                          ],
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Icon(Icons.location_on, size: 14),
                      SizedBox(width: 4),
                      Text(restaurant["address"]),
                    ],
                  ),
                  SizedBox(height: 20),

                  Text(
                    "Kategori",
                    style: TextStyle(fontSize: 17, fontWeight: FontWeight.w400),
                  ),
                  Row(
                    children: List<Widget>.generate(
                      restaurant["categories"].length,
                      (index) {
                        return Padding(
                          padding: const EdgeInsets.only(right: 8.0),
                          child: Chip(
                            label: Text(
                              restaurant["categories"][index]["name"],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  SizedBox(height: 25),
                  Text(
                    "Deskripsi",
                    style: TextStyle(fontSize: 17, fontWeight: FontWeight.w400),
                  ),
                  Text(
                    restaurant["description"],
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w400),
                  ),
                  SizedBox(height: 25),

                  Text(
                    "Menu Makanan",
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w400),
                  ),
                  SizedBox(height: 5),
                  Wrap(
                    spacing: 8.0,
                    runSpacing: 8.0,
                    children: List<Widget>.generate(
                      restaurant["menus"]["foods"].length,
                      (index) {
                        return Chip(
                          label: Text(
                            restaurant["menus"]["foods"][index]["name"],
                            style: TextStyle(fontSize: 12),
                          ),
                        );
                      },
                    ),
                  ),
                  SizedBox(height: 25),
                  Text(
                    "Menu Minuman",
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w400),
                  ),
                  SizedBox(height: 5),
                  Wrap(
                    spacing: 8.0,
                    runSpacing: 8.0,
                    children: List<Widget>.generate(
                      restaurant["menus"]["drinks"].length,
                      (index) {
                        return Chip(
                          label: Text(
                            restaurant["menus"]["drinks"][index]["name"],
                            style: TextStyle(fontSize: 12),
                          ),
                        );
                      },
                    ),
                  ),
                  SizedBox(height: 25),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  bool isFavorite = false;
}
