import 'package:material_ui/material_ui.dart';

// Grand Line palette (same as the home screen)
const _deepSea = Color(0xFF071A2E);
const _ocean = Color(0xFF0E3A5C);
const _parchment = Color(0xFFF2DFB0);
const _ink = Color(0xFF3B2412);
const _strawRed = Color(0xFFC62828);
const _gold = Color(0xFFFFC43D);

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

const dreams = [
  Dream(
    title: 'Dream Bike',
    subtitle: 'Freedom & adventure',
    description:
        'Own a Bajaj Dominar 400 with my own earnings, '
        'build a touring setup and explore new places.',
    image: 'assets/images/dreams/dream_bike.png',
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
    image: 'assets/images/dreams/dream_home.png',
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
    image: 'assets/images/dreams/dream_setup.png',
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
    image: 'assets/images/dreams/dream_career.png',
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
    image: 'assets/images/dreams/dream_adventures.png',
    details: [
      'Solo motorcycle trips',
      'Explore Kerala',
      'Travel across India',
      'Camping and adventure',
      'International travel',
    ],
  ),
];

class DreamsScreen extends StatelessWidget {
  const DreamsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _deepSea,
      appBar: AppBar(
        backgroundColor: _deepSea,
        foregroundColor: _parchment,
        surfaceTintColor: Colors.transparent,
        title: const Text(
          'My Horizon',
          style: TextStyle(
            color: _parchment,
            fontFamily: 'serif',
            fontWeight: FontWeight.w900,
            fontSize: 22,
            letterSpacing: 1.2,
          ),
        ),
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(3),
          child: ColoredBox(
            color: _strawRed,
            child: SizedBox(width: double.infinity, height: 3),
          ),
        ),
      ),
      body: Container(
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [_deepSea, _ocean],
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(18, 18, 18, 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'PERSONAL COLLECTION',
                style: TextStyle(
                  color: _gold,
                  fontSize: 11,
                  letterSpacing: 2,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Things I want\nto experience.',
                style: TextStyle(
                  color: _parchment,
                  fontFamily: 'serif',
                  fontSize: 32,
                  height: 1.15,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'A collection of ambitions, places and experiences '
                'that make life meaningful.',
                style: TextStyle(
                  color: _parchment.withValues(alpha: 0.75),
                  height: 1.6,
                  fontSize: 14,
                  fontStyle: FontStyle.italic,
                ),
              ),
              const SizedBox(height: 24),

              _visionCard(),

              const SizedBox(height: 32),

              _sectionHeading(Icons.map, 'My dreams', '06 COLLECTIONS'),

              const SizedBox(height: 16),

              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: dreams.length,
                gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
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

              _sectionHeading(Icons.explore, 'Daily direction', ''),

              const SizedBox(height: 14),

              const _Commitment('Improve my technical skills'),
              const _Commitment(
                'Work towards financial independence',
              ),
              const _Commitment('Take care of my health'),
              const _Commitment('Be present for my family'),
              const _Commitment('Keep learning and building'),
              const _Commitment('Never stop exploring'),

              const SizedBox(height: 24),

              const Center(
                child: Text(
                  'EVERY SMALL STEP COUNTS.',
                  style: TextStyle(
                    color: _gold,
                    fontSize: 10,
                    letterSpacing: 2,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _visionCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: _ocean,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _gold, width: 1.5),
      ),
      child: const Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'MY NORTH STAR',
                  style: TextStyle(
                    color: _gold,
                    fontSize: 10,
                    letterSpacing: 1.8,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 12),
                Text(
                  'Build a life with freedom, purpose and security.',
                  style: TextStyle(
                    color: _parchment,
                    fontFamily: 'serif',
                    fontSize: 19,
                    height: 1.4,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'For myself and the people I care about.',
                  style: TextStyle(
                    color: _parchment,
                    fontSize: 13,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 14),
          Icon(Icons.explore, size: 52, color: _gold),
        ],
      ),
    );
  }

  Widget _sectionHeading(IconData icon, String title, String trailing) {
    return Row(
      children: [
        Icon(icon, color: _strawRed, size: 22),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              color: _parchment,
              fontFamily: 'serif',
              fontSize: 21,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        if (trailing.isNotEmpty)
          Text(
            trailing,
            style: const TextStyle(
              color: _gold,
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
      backgroundColor: _parchment,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(24),
        ),
        side: BorderSide(color: _ink, width: 2),
      ),
      builder: (context) => SafeArea(
        child: DraggableScrollableSheet(
          expand: false,
          initialChildSize: 0.85,
          builder: (context, controller) => ListView(
            controller: controller,
            padding: const EdgeInsets.all(20),
            children: [
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: _ink, width: 2),
                ),
                clipBehavior: Clip.antiAlias,
                child: _LocalImage(
                  path: dream.image,
                  height: 210,
                ),
              ),
              const SizedBox(height: 22),
              Text(
                dream.title,
                style: const TextStyle(
                  color: _ink,
                  fontFamily: 'serif',
                  fontSize: 28,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                dream.subtitle,
                style: const TextStyle(
                  color: _strawRed,
                  fontWeight: FontWeight.w600,
                  fontStyle: FontStyle.italic,
                ),
              ),
              const SizedBox(height: 18),
              Text(
                dream.description,
                style: TextStyle(
                  color: _ink.withValues(alpha: 0.85),
                  height: 1.7,
                ),
              ),
              const SizedBox(height: 25),
              const Text(
                'WHAT I WANT',
                style: TextStyle(
                  color: _strawRed,
                  letterSpacing: 1.5,
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 14),
              ...dream.details.map(
                (detail) => Padding(
                  padding: const EdgeInsets.only(bottom: 13),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.anchor,
                        size: 16,
                        color: _strawRed,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          detail,
                          style: const TextStyle(
                            color: _ink,
                            fontWeight: FontWeight.w500,
                          ),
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

  const _DreamCard({
    required this.dream,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    // Wanted-poster style card: parchment, ink frame, framed picture
    return Material(
      color: _parchment,
      elevation: 6,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: const BorderSide(color: _ink, width: 2),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        splashColor: _strawRed.withValues(alpha: 0.25),
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: _ink, width: 1.5),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: _LocalImage(path: dream.image),
                ),
              ),
              const SizedBox(height: 10),
              Text(
                dream.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: _ink,
                  fontFamily: 'serif',
                  fontWeight: FontWeight.w900,
                  fontSize: 15,
                  letterSpacing: 0.5,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                dream.subtitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: _ink.withValues(alpha: 0.7),
                  fontSize: 11,
                  fontStyle: FontStyle.italic,
                ),
              ),
              const SizedBox(height: 2),
            ],
          ),
        ),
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
            color: _gold,
            size: 19,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                color: _parchment,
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

  const _LocalImage({
    required this.path,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      path,
      width: double.infinity,
      height: height,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stack) => Container(
        color: _ink.withValues(alpha: 0.12),
        height: height,
        width: double.infinity,
        alignment: Alignment.center,
        child: const Icon(
          Icons.image_outlined,
          color: _ink,
          size: 34,
        ),
      ),
    );
  }
}