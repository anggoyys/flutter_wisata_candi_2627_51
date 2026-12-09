import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_wisata_candi_2627_51/provider/auth_provider.dart';
import 'package:flutter_wisata_candi_2627_51/provider/favorit_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();
    final favoriteProvider = context.watch<FavoriteProvider>();

    return Scaffold(
      body: Stack(
        children: [
          Container(
            height: 200,
            width: double.infinity,
            color: Colors.deepPurple,
          ),
          Column(
            children: [
              //Todo 2 Profile Header
              Align(
                alignment: Alignment.topCenter,
                child: Padding(
                  padding: const EdgeInsets.only(top: 200 - 50),
                  child: Stack(
                    alignment: Alignment.bottomRight,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          border: Border.all(width: 2, color: Colors.purple),
                          shape: BoxShape.circle,
                        ),
                        child: const CircleAvatar(
                          radius: 50,
                          backgroundImage: AssetImage(
                            'images/placeholder_image.png',
                          ),
                        ),
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: Icon(Icons.camera_alt, color: Colors.deepPurple),
                      ),
                    ],
                  ),
                ),
              ),
              //Todo 3 Profile Info
              SizedBox(height: 4),
              Divider(color: Colors.deepPurple),
              Row(
                children: [
                  SizedBox(
                    width: MediaQuery.of(context).size.width / 3,
                    child: Row(
                      children: [
                        Icon(Icons.lock, color: Colors.blue),
                        SizedBox(width: 8),
                        Text(
                          "Pengguna",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Text(
                      ' : ${authProvider.username.isEmpty ? '-' : authProvider.username}',
                      style: const TextStyle(fontSize: 18),
                    ),
                  ),
                  Icon(Icons.edit),
                ],
              ),
              SizedBox(height: 4),
              Divider(color: Colors.deepPurple),
              Row(
                children: [
                  SizedBox(
                    width: MediaQuery.of(context).size.width / 3,
                    child: Row(
                      children: [
                        Icon(Icons.person, color: Colors.blue),
                        SizedBox(width: 8),
                        Text(
                          "Nama",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Text(
                      ' : ${authProvider.name.isEmpty ? '-' : authProvider.name}',
                      style: const TextStyle(fontSize: 18),
                    ),
                  ),
                  Icon(Icons.edit),
                ],
              ),
              SizedBox(height: 4),
              Divider(color: Colors.deepPurple),
              Row(
                children: [
                  SizedBox(
                    width: MediaQuery.of(context).size.width / 3,
                    child: Row(
                      children: [
                        Icon(Icons.favorite, color: Colors.blue),
                        SizedBox(width: 8),
                        Text(
                          "Favorit",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Text(
                      ' : ${favoriteProvider.count}',
                      style: TextStyle(fontSize: 18),
                    ),
                  ),
                ],
              ),
              //Todo 4 Profile Action
              const SizedBox(height: 4),
              Divider(color: Colors.deepPurple[100]),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child:
                    authProvider.isSignedIn
                        ? ElevatedButton.icon(
                          onPressed: () async {
                            final prefs = await SharedPreferences.getInstance();
                            await prefs.remove('isSignedIn');
                            authProvider.signOut();
                          },
                          icon: const Icon(Icons.logout),
                          label: const Text('Sign Out'),
                          style: ElevatedButton.styleFrom(
                            foregroundColor: Colors.white,
                            backgroundColor: Colors.red,
                            minimumSize: const Size(double.infinity, 48),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                        )
                        : ElevatedButton.icon(
                          onPressed: () {
                            Navigator.pushNamed(context, '/signin');
                          },
                          icon: const Icon(Icons.login),
                          label: const Text('Sign In'),
                          style: ElevatedButton.styleFrom(
                            foregroundColor: Colors.white,
                            backgroundColor: Colors.deepPurple,
                            minimumSize: const Size(double.infinity, 48),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                        ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
