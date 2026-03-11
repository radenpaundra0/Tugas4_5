import 'package:flutter/material.dart';

void main() {
  runApp(const FoodApp());
}

class FoodApp extends StatelessWidget {
  const FoodApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoginPage(),
    );
  }
}

////////////////////////////////////////////////////////////
/// MODEL MAKANAN
////////////////////////////////////////////////////////////

class Food {
  final String name;
  final int price;
  final String image;

  Food(this.name, this.price, this.image);
}

List<Food> cart = [];

////////////////////////////////////////////////////////////
/// LOGIN PAGE
////////////////////////////////////////////////////////////

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(colors: [Colors.orange, Colors.deepOrange]),
        ),
        child: Center(
          child: Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: Padding(
              padding: const EdgeInsets.all(25),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.fastfood, size: 80, color: Colors.orange),
                  const SizedBox(height: 20),
                  const Text(
                    "Food Order App",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 20),
                  const TextField(
                    decoration: InputDecoration(
                      labelText: "Username",
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 15),
                  const TextField(
                    obscureText: true,
                    decoration: InputDecoration(
                      labelText: "Password",
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      minimumSize: const Size(double.infinity, 45),
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const MainPage()),
                      );
                    },
                    child: const Text("Login"),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

////////////////////////////////////////////////////////////
/// MAIN PAGE (BOTTOM NAVIGATION)
////////////////////////////////////////////////////////////

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int index = 0;

  final pages = [const HomePage(), const CartPage()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,
        selectedItemColor: Colors.orange,
        onTap: (value) {
          setState(() {
            index = value;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.restaurant_menu),
            label: "Menu",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: "Cart",
          ),
        ],
      ),
    );
  }
}

////////////////////////////////////////////////////////////
/// HOME PAGE
////////////////////////////////////////////////////////////

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Food> foods = [
    Food(
      "Burger",
      25000,
      "https://cdn-icons-png.flaticon.com/512/1046/1046784.png",
    ),
    Food(
      "Pizza",
      50000,
      "https://cdn-icons-png.flaticon.com/512/1404/1404945.png",
    ),
    Food(
      "Noodle",
      20000,
      "https://cdn-icons-png.flaticon.com/512/2718/2718224.png",
    ),
  ];

  List<Food> filteredFood = [];

  @override
  void initState() {
    filteredFood = foods;
    super.initState();
  }

  void searchFood(String text) {
    setState(() {
      filteredFood = foods
          .where((food) => food.name.toLowerCase().contains(text.toLowerCase()))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Food Menu"),
        backgroundColor: Colors.orange,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            ////////////////////////////////////////////////////
            /// SEARCH MENU
            ////////////////////////////////////////////////////
            TextField(
              onChanged: searchFood,
              decoration: InputDecoration(
                hintText: "Cari makanan...",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),

            const SizedBox(height: 20),

            ////////////////////////////////////////////////////
            /// LISTVIEW MENU
            ////////////////////////////////////////////////////
            Expanded(
              child: ListView.builder(
                itemCount: filteredFood.length,
                itemBuilder: (context, index) {
                  final food = filteredFood[index];

                  return Card(
                    elevation: 5,
                    margin: const EdgeInsets.only(bottom: 15),
                    child: ListTile(
                      leading: Image.network(food.image, width: 50),
                      title: Text(food.name),
                      subtitle: Text("Rp ${food.price}"),
                      trailing: const Icon(Icons.arrow_forward_ios),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => DetailPage(food: food),
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

////////////////////////////////////////////////////////////
/// DETAIL PAGE
////////////////////////////////////////////////////////////

class DetailPage extends StatelessWidget {
  final Food food;

  const DetailPage({super.key, required this.food});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(food.name),
        backgroundColor: Colors.deepOrange,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Image.network(food.image, height: 150),
            const SizedBox(height: 20),
            Text(
              food.name,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text("Rp ${food.price}", style: const TextStyle(fontSize: 20)),
            const Spacer(),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepOrange,
                minimumSize: const Size(double.infinity, 50),
              ),
              onPressed: () {
                cart.add(food);

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Masuk keranjang")),
                );
              },
              child: const Text("Tambah ke Keranjang"),
            ),
          ],
        ),
      ),
    );
  }
}

////////////////////////////////////////////////////////////
/// CART PAGE
////////////////////////////////////////////////////////////

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  int totalPrice() {
    int total = 0;
    for (var food in cart) {
      total += food.price;
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Keranjang"),
        backgroundColor: Colors.green,
      ),
      body: cart.isEmpty
          ? const Center(child: Text("Keranjang kosong"))
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: cart.length,
                    itemBuilder: (context, index) {
                      final food = cart[index];

                      return ListTile(
                        leading: Image.network(food.image, width: 50),
                        title: Text(food.name),
                        subtitle: Text("Rp ${food.price}"),
                      );
                    },
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      Text(
                        "Total: Rp ${totalPrice()}",
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          minimumSize: const Size(double.infinity, 50),
                        ),
                        onPressed: () {
                          showDialog(
                            context: context,
                            builder: (_) => AlertDialog(
                              title: const Text("Sukses"),
                              content: const Text("Pesanan berhasil diproses!"),
                              actions: [
                                TextButton(
                                  onPressed: () {
                                    cart.clear();
                                    Navigator.pop(context);
                                  },
                                  child: const Text("OK"),
                                ),
                              ],
                            ),
                          );
                        },
                        child: const Text("Bayar"),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}
