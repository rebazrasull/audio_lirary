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

class CategoriesMystery extends StatelessWidget {
  const CategoriesMystery({super.key});

  static const List<CategoryItem> _categories = [
    CategoryItem(
      title: 'The Trees of Pride',
      subtitle: 'G. K. (Gilbert Keith) Chesterton',
      imageUrl:
          'https://www.digitalbook.io/ol/covers.openlibrary.org/b/id/5023535-L.jpg',
    ),
    CategoryItem(
      title: 'The Boy Scouts of the Flying Squadron',
      subtitle: 'Robert Shaler',
      imageUrl:
          'https://www.digitalbook.io/ol/covers.openlibrary.org/b/id/2757005-L.jpg',
    ),
    CategoryItem(
      title: 'Hoofbeats on the Turnpike',
      subtitle: 'Mildred A. (Mildred Augustine) Wirt',
      imageUrl:
          'https://www.digitalbook.io/ol/covers.openlibrary.org/b/id/6275927-L.jpg',
    ),
       CategoryItem(
      title: 'The Secret of the Tower',
      subtitle: 'Anthony Hope',
      imageUrl:
          'https://www.digitalbook.io/ol/covers.openlibrary.org/b/id/5842015-L.jpg',
    ),
       CategoryItem(
      title: 'A Secret Inheritance (Volume 2 of 3)',
      subtitle: 'B. L. (Benjamin Leopold) Farjeon',
      imageUrl:
          'https://www.digitalbook.io/ol/covers.openlibrary.org/b/id/5807401-L.jpg',
    ),
       CategoryItem(
      title: 'The Arrow of Fire A Mystery Story for Boys',
      subtitle: 'Roy J. (Roy Judson) Snell',
      imageUrl:
          'https://www.digitalbook.io/ol/covers.openlibrary.org/b/id/12614454-L.jpg',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.brown,
      appBar: AppBar(
        title: const Text('Categories Mystery'),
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