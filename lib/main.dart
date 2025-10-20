import 'dart:math';
import 'package:flutter/material.dart';
import 'User.dart'; // contiene UserModel e UserWidget

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Babbeo Natale Segreto',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.red),
      ),
      home: const MyHomePage(title: 'Babbeo Natale Segreto'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  late List<User> users;
  late TextEditingController controller;

  @override
  void initState() {
    super.initState();
    users = [];
    controller = TextEditingController();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
        actions: [
          IconButton(
            onPressed: addUserToList,
            icon: const Icon(Icons.add),
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Ecco i presenti:',
              style: TextStyle(
                color: Colors.black54,
                fontSize: 55,
              ),
            ),
            Expanded(
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                ),
                itemCount: users.length,
                itemBuilder: (BuildContext context, int index) {
                  return UserWidget(user: users[index]);
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: randomize,
        child: const Icon(Icons.card_giftcard),
      ),
    );
  }

  void randomize() {
    if (users.length < 2) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('C’è pochissima gente'),
          content: const Text('Questo gioco funziona meglio in compagnia!'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Va bene'),
            ),
          ],
        ),
      );
      return;
    }

    // crea una copia casuale
    List<User> extraction= [...users];
    var list = [for (int i = 0; i < users.length; i++) i];
    list.shuffle();
    print(list);
    for (int i =0; i< list.length; i++) {
      users.elementAt(list.elementAt(i)).giftTo=users.elementAt(list.elementAt((i+1)%users.length)).name;
    }
    print(users);
    setState(() {});
  }

  Future<void> addUserToList() async {
    String? name = await openDialog();
    if (name != null && name.isNotEmpty) {
      setState(() {
        users.add(User(name: name, color: rainbowColors.elementAt(users.length%rainbowColors.length)));
      });
    }
  }

  Future<String?> openDialog() => showDialog<String?>(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text("Inserisci il tuo nome"),
      content: TextField(
        autofocus: true,
        controller: controller,
        decoration: const InputDecoration(),
      ),
      actions: [
        TextButton(onPressed: submit, child: const Text("Conferma")),
      ],
    ),
  );

  void submit() {
    Navigator.of(context).pop(controller.text);
    controller.clear();
  }

  final List<Color> rainbowColors = [
    Colors.red,
    Colors.orange,
    Colors.yellow,
    Colors.green,
    Colors.blue,
    Colors.indigo,
    Colors.purple,
  ];
  
}
