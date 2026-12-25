import 'package:audio_library/features/home/audiobook/audio_book_details_screen.dart';
import 'package:flutter/material.dart';

class CategoryItem {
  final String title;
  final String subtitle;
  final String imageUrl;

  const CategoryItem({
    required this.title,
    required this.subtitle,
    required this.imageUrl,
  });
}

class CategoriesChildren extends StatelessWidget {
  const CategoriesChildren({super.key});

  static const List<CategoryItem> _categories = [
    CategoryItem(
      title: 'The Merry Men, and Other Tales and Fables',
      subtitle: 'Robert Louis Stevenson',
      imageUrl:
          'https://www.digitalbook.io/ol/covers.openlibrary.org/b/id/5979479-L.jpg',
    ),
    CategoryItem(
      title: 'The Wonderful Story of Lincoln And the Meaning of His Life for the Youth and Patriotism of America',
      subtitle: 'C. M. (Charles McClellan) Stevens',
      imageUrl:
          'https://www.digitalbook.io/ol/covers.openlibrary.org/b/id/7224514-L.jpg',
    ),
    CategoryItem(
      title: 'Quarter-Back Bates',
      subtitle: 'Ralph Henry Barbour',
      imageUrl:
          'https://www.digitalbook.io/ol/covers.openlibrary.org/b/id/11914147-L.jpg',
    ),
       CategoryItem(
      title: 'Laugh and play: A collection of original stories',
      subtitle: 'unknown',
      imageUrl:
          'https://www.digitalbook.io/ol/covers.openlibrary.org/b/id/2753029-L.jpg',
    ),
       CategoryItem(
      title: 'Motor Boat Boys on the St. Lawrence Or, Solving the Mystery of the Thousand Islands',
      subtitle: 'Louis Arundel',
      imageUrl:
          'https://www.digitalbook.io/ol/covers.openlibrary.org/b/id/15020941-L.jpg',
    ),
       CategoryItem(
      title: 'The Crew of the Water Wagtail',
      subtitle: 'R. M. (Robert Michael) Ballantyne',
      imageUrl:
          'https://www.digitalbook.io/ol/covers.openlibrary.org/b/id/2754302-L.jpg',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.brown,
      appBar: AppBar(
        title: const Text('Categories Children'),
        backgroundColor: Colors.brown.shade800,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        itemCount: _categories.length,
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        itemBuilder: (BuildContext context, int index) {
          final item = _categories[index];

          return Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 12.0,
              vertical: 6.0,
            ),
            child: Card(
              elevation: 0,
              color: Colors.brown.shade200,
              clipBehavior: Clip.antiAlias,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.0),
              ),
              child: InkWell(
                onTap: () {
                   Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => AudioBookDetailsScreen(
          title: item.title,
          image: item.imageUrl,
          subtitle: item.subtitle,
        ),
      ),
    );
                  
                },
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      ClipRRect(
                      borderRadius: BorderRadius.circular(8.0),
                      child: Image.network(
                        item.imageUrl,
                        height: 110,
                        width: 80,
                        fit: BoxFit.fill,
                        loadingBuilder: (context, child, progress) {
                          if (progress == null) return child;
                          return const SizedBox(
                            height: 110,
                            width: 80,
                            child: Center(
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                              ),
                            ),
                          );
                        },
                        errorBuilder: (context, error, stackTrace) {
                          return const SizedBox(
                            height: 110,
                            width: 80,
                            child: Center(
                              child: Icon(Icons.broken_image),
                            ),
                          );
                        },
                      ),
                         ),
                      const SizedBox(width: 14.0),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.title,
                              style: const TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                            ),
                            const SizedBox(height: 6.0),
                            Text(
                              item.subtitle,
                              style: const TextStyle(
                                fontSize: 14,
                                color: Colors.black54,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Icon(
                        Icons.chevron_right,
                        color: Colors.black45,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}