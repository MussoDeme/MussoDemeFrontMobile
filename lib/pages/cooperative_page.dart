import 'package:flutter/material.dart';

class CooperativePage extends StatelessWidget {
  const CooperativePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // En-tête violet
            Container(
              color: const Color(0xFF4A0072), // violet foncé
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Icon(Icons.arrow_back, color: Colors.white),
                  const Text(
                    "10:00",
                    style: TextStyle(color: Colors.transparent), // centrage visuel
                  ),
                  const Icon(Icons.notifications_none, color: Colors.white),
                ],
              ),
            ),

            // Titre + bouton +
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Copérative",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Container(
                    decoration: const BoxDecoration(
                      color: Color(0xFF4A0072),
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      onPressed: () {},
                      icon: const Icon(Icons.add, color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),

            // Liste des messages
            Expanded(
              child: ListView(
                children: const [
                  CooperativeTile(
                    imagePath: 'assets/images/musso1.jpg',
                    title: 'MussoDèmè',
                    subtitle: 'Aïssa : Bonjour',
                    date: '26/10/2025',
                  ),
                  CooperativeTile(
                    imagePath: 'assets/images/musso2.jpg',
                    title: 'MussoSutura',
                    subtitle: 'Aïssa : 🎙️1:07',
                    date: '26/10/2025',
                  ),
                  CooperativeTile(
                    imagePath: 'assets/images/musso3.jpg',
                    title: 'ANMUSOW',
                    subtitle: 'Aïssa : 📹 Appel vidéo',
                    date: '26/10/2025',
                  ),
                  CooperativeTile(
                    imagePath: 'assets/images/musso4.jpg',
                    title: 'Mussow',
                    subtitle: 'Aïssa : 📞 Appel vical',
                    date: '26/10/2025',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),

      // Barre de navigation inférieure
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color(0xFF4A0072),
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white70,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Accueil',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.storage),
            label: 'Formation',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}

// ---- Widget de chaque ligne de discussion ----
class CooperativeTile extends StatelessWidget {
  final String imagePath;
  final String title;
  final String subtitle;
  final String date;

  const CooperativeTile({
    super.key,
    required this.imagePath,
    required this.title,
    required this.subtitle,
    required this.date,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        radius: 26,
        backgroundImage: AssetImage(imagePath),
      ),
      title: Text(
        title,
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
      subtitle: Text(subtitle),
      trailing: Text(
        date,
        style: const TextStyle(color: Colors.black54, fontSize: 13),
      ),
      onTap: () {},
    );
  }
}
