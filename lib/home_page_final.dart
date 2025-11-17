import 'package:flutter/material.dart';
import 'colors.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'login_page.dart';

//Variables - Hailey Crawford//
var habbit1 = "Make the Bed";
var time1 = "8:00 am";
var icon1 = "A";
var habbit2 = "ADD";
var time2 = "";
var icon2 = "+";
var habbit3 = "ADD";
var time3 = "";
var icon3 = "+";
var habbit4 = "ADD";
var time4 = "";
var icon4 = "+";
var habbit5 = "ADD";
var time5 = "";
var icon5 = "+";
var habbit6 = "ADD";
var time6 = "";
var icon6 = "+";

// Home Page - Hailey Crawford//

class ListTileApp extends StatefulWidget {
  const ListTileApp({super.key});

  @override
  State<ListTileApp> createState() => _ListTileAppState();
}

class _ListTileAppState extends State<ListTileApp> {
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: ListTileExample());
  }
}

class ListTileExample extends StatelessWidget {
  const ListTileExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        title: const Text('Habbit', style: TextStyle(fontSize: 50)),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await FirebaseAuth.instance.signOut();
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const LoginPage()),
              );
            },
          ),
        ],
      ),

      body: ListView(
        children: <Widget>[
          ListTile(title: Center(child: Text('Welcome'))),
          ListTile(
            leading: CircleAvatar(
              backgroundColor: Color.fromARGB(255, 137, 208, 195),
              child: Text(icon1),
            ),
            title: Text(habbit1),
            subtitle: Text(time1),
            tileColor: Color.fromARGB(255, 1, 139, 139),
            textColor: Color.fromARGB(255, 255, 255, 255),
          ),
          Divider(height: 0),
          ListTile(
            leading: ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const AddHabbitScreen(),
                  ),
                );
              },
              style: ButtonStyle(
                backgroundColor: WidgetStatePropertyAll(
                  Color.fromARGB(255, 137, 208, 195),
                ),
              ),
              child: Text(
                icon2,
                style: TextStyle(color: Color.fromARGB(255, 255, 255, 255)),
              ),
            ),
            title: Text(habbit2),
            subtitle: Text(time2),
            tileColor: Color.fromARGB(255, 1, 139, 139),
            textColor: Color.fromARGB(255, 255, 255, 255),
          ),
          Divider(height: 0),

          ListTile(
            leading: ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const AddHabbitScreen(),
                  ),
                );
              },
              style: ButtonStyle(
                backgroundColor: WidgetStatePropertyAll(
                  Color.fromARGB(255, 137, 208, 195),
                ),
              ),
              child: Text(
                icon3,
                style: TextStyle(color: Color.fromARGB(255, 255, 255, 255)),
              ),
            ),
            title: Text(habbit3),
            subtitle: Text(time3),
            tileColor: Color.fromARGB(255, 1, 139, 139),
            textColor: Color.fromARGB(255, 255, 255, 255),
          ),
          Divider(height: 0),

          ListTile(
            leading: ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const AddHabbitScreen(),
                  ),
                );
              },
              style: ButtonStyle(
                backgroundColor: WidgetStatePropertyAll(
                  Color.fromARGB(255, 137, 208, 195),
                ),
              ),
              child: Text(
                icon4,
                style: TextStyle(color: Color.fromARGB(255, 255, 255, 255)),
              ),
            ),
            title: Text(habbit4),
            subtitle: Text(time4),
            tileColor: Color.fromARGB(255, 1, 139, 139),
            textColor: Color.fromARGB(255, 255, 255, 255),
          ),

          Divider(height: 0),

          ListTile(
            leading: ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const AddHabbitScreen(),
                  ),
                );
              },
              style: ButtonStyle(
                backgroundColor: WidgetStatePropertyAll(
                  Color.fromARGB(255, 137, 208, 195),
                ),
              ),
              child: Text(
                icon5,
                style: TextStyle(color: Color.fromARGB(255, 255, 255, 255)),
              ),
            ),
            title: Text(habbit5),
            subtitle: Text(time5),
            tileColor: Color.fromARGB(255, 1, 139, 139),
            textColor: Color.fromARGB(255, 255, 255, 255),
          ),

          Divider(height: 0),

          ListTile(
            leading: ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const AddHabbitScreen(),
                  ),
                );
              },
              style: ButtonStyle(
                backgroundColor: WidgetStatePropertyAll(
                  Color.fromARGB(255, 137, 208, 195),
                ),
              ),
              child: Text(
                icon6,
                style: TextStyle(color: Color.fromARGB(255, 255, 255, 255)),
              ),
            ),
            title: Text(habbit6),
            subtitle: Text(time6),
            tileColor: Color.fromARGB(255, 1, 139, 139),
            textColor: Color.fromARGB(255, 255, 255, 255),
          ),

          Divider(height: 20),

          ListTile(
            tileColor: Color.fromARGB(255, 1, 139, 139),
            textColor: Color.fromARGB(255, 255, 255, 255),
            leading: ElevatedButton.icon(
              onPressed: null,
              label: const Text(''),
              icon: const Icon(
                Icons.trending_up,
                color: Color.fromARGB(255, 252, 252, 252),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 0, 0, 0),
              ),
            ),
            title: Text("Trending Topics"),
          ),
        ],
      ),
    );
  }
}

// Add Habbit Screen -  Hailey Crawford//
class AddHabbitScreen extends StatelessWidget {
  const AddHabbitScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Habbit')),
      body: ListView(
        children: <Widget>[
          ListTile(
            leading: ElevatedButton.icon(
              onPressed: () {
                habbit2 = "Stretch";
                time2 = "9:00 am";
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ListTileExample(),
                  ),
                );
              },
              icon: const Icon(Icons.check, color: Colors.white),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 137, 208, 195),
              ),
              label: const Text(
                'Add',
                style: TextStyle(color: Color.fromARGB(255, 255, 255, 255)),
              ),
            ),
            title: const Text('Stretch'),
            subtitle: const Text('9:00 am'),
            tileColor: const Color.fromARGB(255, 1, 139, 139),
            textColor: const Color.fromARGB(255, 255, 255, 255),
          ),

          Divider(height: 0),
          ListTile(
            leading: ElevatedButton.icon(
              onPressed: () {
                habbit3 = "Do 10 Push-ups";
                time3 = "10:00 am";
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ListTileExample(),
                  ),
                );
              },
              icon: const Icon(Icons.check, color: Colors.white),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 137, 208, 195),
              ),
              label: const Text(
                'Add',
                style: TextStyle(color: Color.fromARGB(255, 255, 255, 255)),
              ),
            ),
            title: const Text('Do 10 Push-ups'),
            subtitle: const Text('10:00 am'),
            tileColor: const Color.fromARGB(255, 1, 139, 139),
            textColor: const Color.fromARGB(255, 255, 255, 255),
          ),
          Divider(height: 0),
          ListTile(
            leading: ElevatedButton.icon(
              onPressed: () {
                habbit4 = "Read a Book";
                time4 = "12:00 pm";
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ListTileExample(),
                  ),
                );
              },
              icon: const Icon(Icons.check, color: Colors.white),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 137, 208, 195),
              ),
              label: const Text(
                'Add',
                style: TextStyle(color: Color.fromARGB(255, 255, 255, 255)),
              ),
            ),
            title: const Text('Read a Book'),
            subtitle: const Text('12:00 pm'),
            tileColor: const Color.fromARGB(255, 1, 139, 139),
            textColor: const Color.fromARGB(255, 255, 255, 255),
          ),

          Divider(height: 0),

          ListTile(
            leading: ElevatedButton.icon(
              onPressed: () {
                habbit5 = "Go for a Walk";
                time5 = "5:00 pm";
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ListTileExample(),
                  ),
                );
              },
              icon: const Icon(Icons.check, color: Colors.white),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 137, 208, 195),
              ),
              label: const Text(
                'Add',
                style: TextStyle(color: Color.fromARGB(255, 255, 255, 255)),
              ),
            ),
            title: const Text('Go for a Walk'),
            subtitle: const Text('5:00 pm'),
            tileColor: const Color.fromARGB(255, 1, 139, 139),
            textColor: const Color.fromARGB(255, 255, 255, 255),
          ),

          Divider(height: 0),

          ListTile(
            leading: ElevatedButton.icon(
              onPressed: () {
                habbit6 = "Meditate";
                time6 = "8:00 pm";
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ListTileExample(),
                  ),
                );
              },
              icon: const Icon(Icons.check, color: Colors.white),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 137, 208, 195),
              ),
              label: const Text(
                'Add',
                style: TextStyle(color: Color.fromARGB(255, 255, 255, 255)),
              ),
            ),
            title: const Text('Meditate'),
            subtitle: const Text('8:00pm'),
            tileColor: const Color.fromARGB(255, 1, 139, 139),
            textColor: const Color.fromARGB(255, 255, 255, 255),
          ),
        ],
      ),
    );
  }
}
