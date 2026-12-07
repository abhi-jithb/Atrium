import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';

class Dream {
  final String title;
  final String subtitle;
  final String description;
  final String image;
  final List<String> details;

  const Dream({
    required this.title,
    required this.subtitle,
    required this.description,
    required this.image,
    required this.details,
  });
}

class TravelPlace {
  final String name;
  final String description;
  final String image;
  final int distanceKm;
  final int fuel;
  final int food;
  final int entry;
  final int misc;

  const TravelPlace({
    required this.name,
    required this.description,
    required this.image,
    required this.distanceKm,
    required this.fuel,
    required this.food,
    required this.entry,
    required this.misc,
  });

  int get total => fuel + food + entry + misc;
}

const dreams = [
  Dream(
    title: 'Dream Bike',
    subtitle: 'Freedom & adventure',
    description:
        'Own a Bajaj Dominar 400 with my own earnings, '
        'build a touring setup and explore new places.',
    image: 'assets/images/dreams/dream_bike.jpg',
    details: [
      'Bajaj Dominar 400',
      'Touring accessories',
      'Quality riding gear',
      'Long-distance road trips',
    ],
  ),
  Dream(
    title: 'Dream Home',
    subtitle: 'A place of my own',
    description:
        'Build a customised two-storey house with '
        'beautiful interiors, a garage and a dedicated workspace.',
    image: 'assets/images/dreams/dream_home.jpg',
    details: [
      'Two-storey architecture',
      'Spacious garage',
      'Customised interiors',
      'Dedicated workspace',
      'Garden and comfortable living spaces',
    ],
  ),
  Dream(
    title: 'Dream Setup',
    subtitle: 'My creative workspace',
    description:
        'A comfortable and powerful workspace for '
        'coding, learning, creating and building products.',
    image: 'assets/images/dreams/dream_setup.jpg',
    details: [
      'MacBook',
      'External monitor',
      'Mechanical keyboard',
      'Comfortable desk and chair',
      'Quality headphones',
    ],
  ),
  Dream(
    title: 'My Career',
    subtitle: 'Developer to founder',
    description:
        'Become a capable software developer, '
        'build useful products and eventually start a technology company.',
    image: 'assets/images/dreams/dream_career.jpg',
    details: [
      'Become a skilled software developer',
      'Master backend development',
      'Build and launch products',
      'Gain professional experience',
      'Start a sustainable technology company',
    ],
  ),
  Dream(
    title: 'My Family',
    subtitle: 'Security & happiness',
    description:
        'Build a financially secure life and give '
        'my family comfort, care and memorable experiences.',
    image: 'assets/images/dreams/dream_family.jpg',
    details: [
      'Financial independence',
      'Support my parents',
      'Secure healthcare',
      'Family trips',
      'Spend meaningful time together',
    ],
  ),
  Dream(
    title: 'My Adventures',
    subtitle: 'Places & experiences',
    description:
        'Explore Kerala, travel across India, '
        'experience different cultures and go on road trips.',
    image: 'assets/images/dreams/dream_adventures.jpg',
    details: [
      'Solo motorcycle trips',
      'Explore Kerala',
      'Travel across India',
      'Camping and adventure',
      'International travel',
    ],
  ),
];

const travelPlaces = [
  TravelPlace(
    name: 'Munroe Island',
    description: 'Backwaters, village life and canoe rides.',
    image: 'assets/images/dreams/place_munroe_island.jpg',
    distanceKm: 25,
    fuel: 150,
    food: 200,
    entry: 400,
    misc: 100,
  ),
  TravelPlace(
    name: 'Thangassery Lighthouse',
    description: 'Historic lighthouse and coastal views.',
    image: 'assets/images/dreams/place_thangassery.jpg',
    distanceKm: 7,
    fuel: 60,
    food: 150,
    entry: 30,
    misc: 60,
  ),
  TravelPlace(
    name: "Jatayu Earth's Center",
    description: 'Giant sculpture, hilltop views and activities.',
    image: 'assets/images/dreams/place_jatayu.jpg',
    distanceKm: 45,
    fuel: 300,
    food: 300,
    entry: 700,
    misc: 200,
  ),
  TravelPlace(
    name: 'Thenmala',
    description: 'Forest trails, dam and eco-tourism.',
    image: 'assets/images/dreams/place_thenmala.jpg',
    distanceKm: 67,
    fuel: 450,
    food: 300,
    entry: 200,
    misc: 200,
  ),
  TravelPlace(
    name: 'Palaruvi Waterfalls',
    description: 'Waterfall and nature experience.',
    image: 'assets/images/dreams/place_palaruvi.jpg',
    distanceKm: 80,
    fuel: 550,
    food: 300,
    entry: 150,
    misc: 200,
  ),
  TravelPlace(
    name: 'Varkala Cliff',
    description: 'Cliff views, beach and sunset.',
    image: 'assets/images/dreams/place_varkala.jpg',
    distanceKm: 45,
    fuel: 300,
    food: 300,
    entry: 0,
    misc: 200,
  ),
  TravelPlace(
    name: 'Kappil Beach',
    description: 'Coastline and backwater scenery.',
    image: 'assets/images/dreams/place_kappil.jpg',
    distanceKm: 55,
    fuel: 350,
    food: 250,
    entry: 0,
    misc: 150,
  ),
];

class DreamsScreen extends StatelessWidget {
  const DreamsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        title: const Text(
          'My Horizon',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(18, 12, 18, 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'PERSONAL COLLECTION',
              style: TextStyle(
                color: AppColors.accent,
                fontSize: 11,
                letterSpacing: 2,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Things I want\nto experience.',
              style: TextStyle(
                color: AppColors.textPrimary,
                fontSize: 32,
                height: 1.15,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'A collection of ambitions, places and experiences '
              'that make life meaningful.',
              style: TextStyle(
                color: AppColors.textSecondary,
                height: 1.6,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 24),
            _visionCard(),
            const SizedBox(height: 32),
            _sectionHeading('My dreams', '06 COLLECTIONS'),
            const SizedBox(height: 16),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: dreams.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 14,
                childAspectRatio: 0.78,
              ),
              itemBuilder: (context, index) {
                final dream = dreams[index];
                return _DreamCard(
                  dream: dream,
                  onTap: () => _showDream(context, dream),
                );
              },
            ),
            const SizedBox(height: 34),
            _sectionHeading('Places to explore', 'FROM KOLLAM'),
            const SizedBox(height: 8),
            const Text(
              'Trips I want to take, starting from home.',
              style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
            ),
            const SizedBox(height: 16),
            ...travelPlaces.map(
              (place) => Padding(
                padding: const EdgeInsets.only(bottom: 14),
                child: _TravelCard(place: place),
              ),
            ),
            const SizedBox(height: 28),
            _sectionHeading('Daily direction', ''),
            const SizedBox(height: 14),
            const _Commitment('Improve my technical skills'),
            const _Commitment('Work towards financial independence'),
            const _Commitment('Take care of my health'),
            const _Commitment('Be present for my family'),
            const _Commitment('Keep learning and building'),
            const _Commitment('Never stop exploring'),
            const SizedBox(height: 24),
            const Center(
              child: Text(
                'EVERY SMALL STEP COUNTS.',
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 10,
                  letterSpacing: 2,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _visionCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'MY NORTH STAR',
            style: TextStyle(
              color: AppColors.accent,
              fontSize: 10,
              letterSpacing: 1.8,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 12),
          Text(
            'Build a life with freedom, purpose and security.',
            style: TextStyle(
              color: AppColors.textPrimary,
              fontSize: 19,
              height: 1.4,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'For myself and the people I care about.',
            style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
          ),
        ],
      ),
    );
  }

  Widget _sectionHeading(String title, String trailing) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: AppColors.textPrimary,
            fontSize: 21,
            fontWeight: FontWeight.bold,
          ),
        ),
        if (trailing.isNotEmpty)
          Text(
            trailing,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 10,
              letterSpacing: 1,
            ),
          ),
      ],
    );
  }

  void _showDream(BuildContext context, Dream dream) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) => SafeArea(
        child: DraggableScrollableSheet(
          expand: false,
          initialChildSize: 0.85,
          builder: (context, controller) => ListView(
            controller: controller,
            padding: const EdgeInsets.all(20),
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: _LocalImage(path: dream.image, height: 210),
              ),
              const SizedBox(height: 22),
              Text(
                dream.title,
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 27,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                dream.subtitle,
                style: const TextStyle(color: AppColors.accent),
              ),
              const SizedBox(height: 18),
              Text(
                dream.description,
                style: const TextStyle(
                  color: AppColors.textSecondary,
                  height: 1.7,
                ),
              ),
              const SizedBox(height: 25),
              const Text(
                'WHAT I WANT',
                style: TextStyle(
                  color: AppColors.accent,
                  letterSpacing: 1.5,
                  fontSize: 11,
                ),
              ),
              const SizedBox(height: 14),
              ...dream.details.map(
                (detail) => Padding(
                  padding: const EdgeInsets.only(bottom: 13),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.circle,
                        size: 7,
                        color: AppColors.accent,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          detail,
                          style: const TextStyle(color: AppColors.textPrimary),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DreamCard extends StatelessWidget {
  final Dream dream;
  final VoidCallback onTap;

  const _DreamCard({required this.dream, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.border),
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: _LocalImage(path: dream.image)),
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 11, 12, 13),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    dream.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: AppColors.textPrimary,
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    dream.subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TravelCard extends StatelessWidget {
  final TravelPlace place;

  const _TravelCard({required this.place});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 155,
            width: double.infinity,
            child: _LocalImage(path: place.image),
          ),
          Padding(
            padding: const EdgeInsets.all(15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  place.name,
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  place.description,
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 13),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '${place.distanceKm} km one way',
                      style: const TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 12,
                      ),
                    ),
                    Text(
                      '₹${place.total} approx.',
                      style: const TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const Divider(color: AppColors.border, height: 24),
                _ExpenseLine(label: 'Fuel', amount: place.fuel),
                _ExpenseLine(label: 'Food & water', amount: place.food),
                _ExpenseLine(label: 'Entry / activities', amount: place.entry),
                _ExpenseLine(label: 'Miscellaneous', amount: place.misc),
                const SizedBox(height: 8),
                const Text(
                  'Planning estimate for one person. Verify tickets and actual costs before travelling.',
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 10,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ExpenseLine extends StatelessWidget {
  final String label;
  final int amount;

  const _ExpenseLine({required this.label, required this.amount});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 12,
            ),
          ),
          Text(
            '₹$amount',
            style: const TextStyle(color: AppColors.textPrimary, fontSize: 12),
          ),
        ],
      ),
    );
  }
}

class _Commitment extends StatelessWidget {
  final String text;

  const _Commitment(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 13),
      child: Row(
        children: [
          const Icon(
            Icons.check_circle_outline,
            color: AppColors.accent,
            size: 19,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontSize: 13,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _LocalImage extends StatelessWidget {
  final String path;
  final double? height;

  const _LocalImage({required this.path, this.height});

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      path,
      width: double.infinity,
      height: height,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stack) => Container(
        color: AppColors.surfaceElevated,
        height: height,
        width: double.infinity,
        alignment: Alignment.center,
        child: const Icon(
          Icons.image_outlined,
          color: AppColors.textSecondary,
          size: 34,
        ),
      ),
    );
  }
}
