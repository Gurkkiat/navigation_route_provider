import 'package:flutter/material.dart';
import 'package:navigate_route_provider/provider.dart';
import 'package:navigate_route_provider/screen/detail_screen.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  static const routeName = '/';

  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final message = context.watch<DataProvider>().message;

    return Scaffold(
      appBar: AppBar(title: const Text('Home Screen')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text(
              message.isEmpty ? '' : message,
              style: const TextStyle(fontSize: 24),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // 1. ส่งค่าไปยัง Provider
                context.read<DataProvider>().updateMessage('this is data from home page');

                // 2. นำทางไปยังหน้า Detail Screen
                Navigator.of(context).pushNamed(DetailScreen.routeName);
              },
              child: const Text('Go to Detail Screen'),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // ใช้ context.read เพื่ออัปเดตข้อมูลใน Provider
          context.read<DataProvider>().updateMessage(
            'this is data from home page',
          );
        },
        child: const Icon(Icons.send),
      ),
    );
  }
}
