import 'package:flutter/material.dart';
import '../services/rest_service.dart';
import '../services/graphql_service.dart';
import '../models/user.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final restService = RestService();
  final graphQLService = GraphQLService();

  List<User> users = [];
  bool loading = false;

  Future<void> loadRestUsers() async {
    setState(() => loading = true);
    final data = await restService.getUsers();
    setState(() {
      users = data;
      loading = false;
    });
  }

  Future<void> loadGraphQLUsers() async {
    setState(() => loading = true);
    final data = await graphQLService.getUsers();
    setState(() {
      users = data;
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("REST & GraphQL")),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: users.length,
              itemBuilder: (context, index) {
                final u = users[index];
                return ListTile(
                  title: Text(u.name),
                  subtitle: Text(u.email),
                );
              },
            ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            onPressed: loadRestUsers,
            child: const Text("REST"),
          ),
          const SizedBox(height: 10),
          FloatingActionButton(
            onPressed: loadGraphQLUsers,
            child: const Text("GQL"),
          ),
        ],
      ),
    );
  }
}
