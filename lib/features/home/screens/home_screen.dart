import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  final List<Map<String, dynamic>> folders = const [
    {'title': 'Achievements', 'icon': Icons.emoji_events_outlined},
    {'title': 'Bike', 'icon': Icons.two_wheeler},
    {'title': 'Birthdays', 'icon': Icons.cake_outlined},
    {'title': 'Money', 'icon': Icons.account_balance_wallet_outlined},
    {'title': 'Dreams', 'icon': Icons.auto_awesome_outlined},
    {'title': 'Goals', 'icon': Icons.track_changes},
    {'title': 'Lessons', 'icon': Icons.menu_book_outlined},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Atrium',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.search),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Personal Locker.',
              style: TextStyle(
                color: Colors.grey,
                fontSize: 14,
              ),
            ),

            const SizedBox(height: 28),

            const Text(
              'Upcoming',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF1B1C20),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Column(
                children: [
                  Icon(
                    Icons.event_available_outlined,
                    size: 30,
                    color: Colors.grey,
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Nothing coming up',
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 28),

            const Text(
              'Your Folders',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 16),

            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: folders.length,
              gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.5,
              ),
              itemBuilder: (context, index) {
                final folder = folders[index];

                return InkWell(
                  borderRadius: BorderRadius.circular(16),
                  onTap: () {
                    if (folder['title'] == 'Achievements') {
                      context.push('/achievements');
                    } else if (folder['title'] == 'Birthdays') {
                      context.push('/birthdays');
                    } else if (folder['title'] == 'Bike') {
                      context.push('/bikes');
                    }
                  },
                  child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1B1C20),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        folder['icon'],
                        size: 25,
                        color: Colors.white,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        folder['title'],
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                )
                );  
              },
            ),
          ],
        ),
      ),
    );
  }
}