import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:mobile_app/models/profile.dart';
import 'package:mobile_app/screens/edit_profile.dart';
import 'package:mobile_app/screens/list_profile.dart';

class DetailProfile extends StatefulWidget {
  final String name;

  const DetailProfile({super.key, required this.name});

  @override
  State<DetailProfile> createState() => _DetailProfileState();
}

class _DetailProfileState extends State<DetailProfile> {
  bool isNuclearMeltdown = false;
  bool isLoading = false;
  String weatherStatus = "Klik tombol untuk cek cuaca";
  late Profile _profile;

  @override
  void initState() {
    super.initState();
    _profile = Profile(
      id: 1,
      profilephoto:
          'https://m.gettywallpapers.com/wp-content/uploads/2023/06/Sad-Anime-Profile-Picture.jpg',
      name: widget.name,
      bio: 'Halo saya adalah seorang programmer lorem ipsum.',
      nim32: '2415354032',
    );
  }

  Future<void> fetchWeather() async {
    setState(() => isLoading = true);

    try {
      final url = Uri.parse('https://api.open-meteo.com/v1/forecast?latitude=-8.65&longitude=115.22&current_weather=true');

      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        double temp = data['current_weather']['temperature'];

        setState(() {
          weatherStatus = temp > 30
              ? "Denpasar lagi panas ($temp°C)"
              : "Cuaca lagi bagus ($temp°C)";
          isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        weatherStatus = "Gagal memuat cuaca";
        isLoading = false;
      });
    }
  }

  Future<void> _openEditProfile() async {
    final updatedProfile = await Navigator.push<Profile>(
      context,
      MaterialPageRoute(
        builder: (context) => EditProfile(profile: _profile),
      ),
    );

    if (updatedProfile != null) {
      setState(() {
        _profile = updatedProfile;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: isNuclearMeltdown ? Colors.red[900] : Colors.white,
      appBar: AppBar(
        title: const Text('Detail Profile'),
        backgroundColor: isNuclearMeltdown ? Colors.black : Colors.deepPurple,
      ),
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 20),
            SizedBox(
              height: 300,
              child: Stack(
                alignment: Alignment.topCenter,
                children: [
                  Container(
                    height: 200,
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage('assets/images/background.jpg'),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Positioned(
                    top: 120,
                    child: CircleAvatar(
                      radius: 80,
                      backgroundImage: NetworkImage(
                        _profile.profilephoto,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            Text(
              _profile.name,
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: isNuclearMeltdown ? Colors.white : Colors.black,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              _profile.nim32,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w100,
              ),
            ),
            const SizedBox(height: 32),
            Text(
              _profile.bio,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w100,
              ),
            ),
            const SizedBox(height: 32),
            ElevatedButton.icon(
              onPressed: _openEditProfile,
              icon: const Icon(Icons.edit),
              label: const Text('Edit Profile'),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              onPressed: () {
                setState(() {
                  isNuclearMeltdown = !isNuclearMeltdown;
                });
              },
              child: Text(
                isNuclearMeltdown ? "ABORT!" : "Nuclear button",
                style: const TextStyle(color: Colors.white),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Text(
                weatherStatus,
                style: const TextStyle(fontSize: 18, fontStyle: FontStyle.italic, color: Colors.blueGrey),
              ),
            ),
            if (isLoading) const CircularProgressIndicator(),
            const SizedBox(height: 10),
            ElevatedButton.icon(
              onPressed: isLoading ? null : fetchWeather,
              icon: const Icon(Icons.cloud_sync),
              label: const Text("Cek cuaca"),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                if (Navigator.canPop(context)) {
                  Navigator.pop(context);
                } else {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ListProfile(),
                    ),
                  );
                }
              },
              child: const Text("Back"),
            ),
          ],
        ),
      ),
    );
  }
}