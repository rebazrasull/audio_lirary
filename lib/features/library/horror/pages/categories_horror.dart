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

class CategoriesHorror extends StatelessWidget {
  const CategoriesHorror({super.key});

  static const List<CategoryItem> _categories = [
    CategoryItem(
      title: 'The Legend of Sleepy Hollow',
      subtitle: 'Washington Irving',
      imageUrl:
          'https://www.digitalbook.io/ol/covers.openlibrary.org/b/id/8243083-L.jpg',
    ),
    CategoryItem(
      title: 'Dracula',
      subtitle: 'Bram Stoker',
      imageUrl:
          'https://www.digitalbook.io/ol/covers.openlibrary.org/b/id/12216503-L.jpg',
    ),
    CategoryItem(
      title: 'Three Ghost Stories',
      subtitle: 'Charles Dickens',
      imageUrl:
          'https://www.digitalbook.io/ol/covers.openlibrary.org/b/id/13478744-L.jpg',
    ),
       CategoryItem(
      title: 'Frankenstein; or, The modern Prometheus',
      subtitle: 'Mary Wollstonecraft Shelley',
      imageUrl:
          'https://cover.digitalbook.io/Frankenstein_or_The_Modern_Prometheus.webp',
    ),
       CategoryItem(
      title: 'Tales of Terror and Mystery',
      subtitle: 'Arthur Conan Doyle',
      imageUrl:
          'https://www.digitalbook.io/ol/covers.openlibrary.org/b/id/8311421-L.jpg',
    ),
       CategoryItem(
      title: 'The Canterville Ghost',
      subtitle: 'Oscar Wilde',
      imageUrl:
          'https://www.digitalbook.io/ol/covers.openlibrary.org/b/id/6960817-L.jpg',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.brown,
      appBar: AppBar(
        title: const Text('Categories Horror'),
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