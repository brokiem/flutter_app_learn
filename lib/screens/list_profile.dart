import 'package:flutter/material.dart';
import 'package:mobile_app/models/profile.dart';
import 'package:mobile_app/screens/detail_profile.dart';

class ListProfile extends StatefulWidget {
  const ListProfile({super.key});

  @override
  State<ListProfile> createState() => _ListProfileState();
}

class _ListProfileState extends State<ListProfile> {
  final List<Profile> profiles = [];
  static const String _defaultProfileName = 'I Putu Pranata Ari Wiguna';

  void addItem() {
    setState(() {
      final lastIndex = profiles.length;
      profiles.add(
        Profile(
          id: lastIndex + 1,
          profilephoto:
              'https://ui-avatars.com/api/?name=I+Putu+Pranata+Ari+Wiguna+${lastIndex + 1}',
          name: '$_defaultProfileName ${lastIndex + 1}',
          bio: 'Flutter Developer',
          nim32: '24153540${(lastIndex + 1).toString().padLeft(2, '0')}',
        ),
      );
    });
  }

  void deleteItem(int index) {
    setState(() {
      profiles.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('List Profile')),
      body: ListView.builder(
        itemCount: profiles.length,
        itemBuilder: (context, index) {
          final profile = profiles[index];
          return Dismissible(
            key: Key(profile.id.toString()),
            onDismissed: (_) {
              final deletedItem = profiles[index];
              deleteItem(index);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Profile ${deletedItem.name} dihapus')),
              );
            },
            background: Container(
              color: Colors.red,
              alignment: Alignment.centerLeft,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: const Icon(Icons.delete, color: Colors.white),
            ),
            child: ListTile(
              leading: CircleAvatar(
                backgroundImage: NetworkImage(profile.profilephoto),
              ),
              title: Text(profile.name),
              subtitle: Text('${profile.nim32} • ${profile.bio}'),
              onTap: () async {
                await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailProfile(name: profile.name),
                  ),
                );
                setState(() {});
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: addItem,
        child: const Icon(Icons.add),
      ),
    );
  }
}



