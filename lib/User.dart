import 'package:flutter/material.dart';

class User {
  String name;
  String? giftTo;
  Color color;

  User({required this.name, this.color = Colors.red});

  @override
  String toString()=> this.name+"->"+this.giftTo!;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return this.name==(other as User).name;
  }
}
class UserWidget extends StatelessWidget {
  final User user;

  const UserWidget({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          user.name,
          style: TextStyle(
            color: user.color,
            fontSize: 32,
            fontWeight: FontWeight.bold,
          ),
        ),
        if (user.giftTo != null)
          ElevatedButton(
            onPressed: () => showDialog(
              context: context,
              builder: (_) => AlertDialog(
                title: const Text('Devi fare il Regalo a...'),
                content: Text(user.giftTo!),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Capito!'),
                  ),
                ],
              ),
            ),
            child: const Text('Fammi vedere'),
          ),
      ],
    );
  }
}
