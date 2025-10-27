import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class GetgroupsScreen extends StatefulWidget {
  const GetgroupsScreen({super.key});

  @override
  State<GetgroupsScreen> createState() => _GetgroupsScreenState();
}

class _GetgroupsScreenState extends State<GetgroupsScreen> {
  final CollectionReference groups = FirebaseFirestore.instance.collection(
    'Groups',
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        title: const Text(
          "Our Groups",
          style: TextStyle(
            fontStyle: FontStyle.italic,
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: groups.snapshots(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const Center(child: Text("Something went wrong"));
          }

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final docs = snapshot.data!.docs;

          if (docs.isEmpty) {
            return const Center(
              child: Text(
                "No Groups Found",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
              ),
            );
          }

          return ListView.builder(
            itemCount: docs.length,
            itemBuilder: (context, index) {
              var group = docs[index].data() as Map<String, dynamic>;

              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ListTile(
                  leading: const Icon(Icons.group, color: Colors.deepPurple),
                  title: Text(
                    group['groupName'] ?? "No Name",
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                  subtitle: Text(group['groupType'] ?? "No Type"),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
