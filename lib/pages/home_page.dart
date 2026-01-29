import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // ================= DATA TRIP =================
  List<Map<String, dynamic>> trips = [
    {
      'title': 'Golden Pavilion',
      'location': 'Kyoto, Japan',
      'price': 500,
    },
    {
      'title': 'Bali Beach',
      'location': 'Bali, Indonesia',
      'price': 350,
    },
  ];

  final TextEditingController titleController = TextEditingController();
  final TextEditingController locationController = TextEditingController();
  final TextEditingController priceController = TextEditingController();

  // ================= DIALOG ADD / EDIT =================
  void showTripDialog({int? index}) {
    if (index != null) {
      titleController.text = trips[index]['title'];
      locationController.text = trips[index]['location'];
      priceController.text = trips[index]['price'].toString();
    } else {
      titleController.clear();
      locationController.clear();
      priceController.clear();
    }

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: Colors.black,
        title: Text(
          index == null ? 'Add Trip' : 'Edit Trip',
          style: const TextStyle(color: Colors.white),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _input(titleController, 'Trip Name'),
            const SizedBox(height: 10),
            _input(locationController, 'Location'),
            const SizedBox(height: 10),
            _input(priceController, 'Price', isNumber: true),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (titleController.text.isEmpty ||
                  locationController.text.isEmpty ||
                  priceController.text.isEmpty) return;

              setState(() {
                if (index == null) {
                  // CREATE
                  trips.add({
                    'title': titleController.text,
                    'location': locationController.text,
                    'price': int.parse(priceController.text),
                  });
                } else {
                  // UPDATE
                  trips[index] = {
                    'title': titleController.text,
                    'location': locationController.text,
                    'price': int.parse(priceController.text),
                  };
                }
              });

              Navigator.pop(context);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  // ================= UI =================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF102A43),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF808EE4),
        onPressed: () => showTripDialog(),
        child: const Icon(Icons.add),
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.black,
        selectedItemColor: const Color(0xFF808EE4),
        unselectedItemColor: Colors.white54,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.bookmark), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: ''),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _header(),
              const SizedBox(height: 16),
              _search(),
              const SizedBox(height: 20),
              const Text(
                'Your Trip List',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),

              // ================= READ =================
              Expanded(
                child: trips.isEmpty
                    ? const Center(
                        child: Text(
                          'No trip yet',
                          style: TextStyle(color: Colors.white54),
                        ),
                      )
                    : ListView.builder(
                        itemCount: trips.length,
                        itemBuilder: (context, index) {
                          final trip = trips[index];

                          return GestureDetector(
                            onTap: () {
                              // KE DETAIL TRIP
                              Navigator.pushNamed(context, '/detail');
                            },
                            onLongPress: () {
                              // DELETE
                              setState(() {
                                trips.removeAt(index);
                              });
                            },
                            child: Container(
                              margin: const EdgeInsets.only(bottom: 12),
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: Colors.black,
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        trip['title'],
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      Text(
                                        trip['location'],
                                        style: const TextStyle(
                                          color: Colors.white54,
                                        ),
                                      ),
                                      Text(
                                        '\$${trip['price']}',
                                        style: const TextStyle(
                                          color: Color(0xFF808EE4),
                                        ),
                                      ),
                                    ],
                                  ),
                                  IconButton(
                                    icon: const Icon(
                                      Icons.edit,
                                      color: Colors.white,
                                    ),
                                    onPressed: () =>
                                        showTripDialog(index: index),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ================= COMPONENT =================
  Widget _header() {
    return Row(
      children: const [
        CircleAvatar(
          backgroundImage: NetworkImage(
            'https://i.pravatar.cc/150?img=5',
          ),
        ),
        SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Hi, Hafidh!',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              'Welcome to Wanderly',
              style: TextStyle(color: Colors.white54),
            ),
          ],
        ),
      ],
    );
  }

  Widget _search() {
    return TextField(
      decoration: InputDecoration(
        hintText: 'Search your destination',
        hintStyle: const TextStyle(color: Colors.white54),
        prefixIcon: const Icon(Icons.search, color: Colors.white),
        filled: true,
        fillColor: Colors.black,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: BorderSide.none,
        ),
      ),
      style: const TextStyle(color: Colors.white),
    );
  }

  Widget _input(
    TextEditingController controller,
    String hint, {
    bool isNumber = false,
  }) {
    return TextField(
      controller: controller,
      keyboardType: isNumber ? TextInputType.number : TextInputType.text,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.white54),
        filled: true,
        fillColor: const Color(0xFF102A43),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
