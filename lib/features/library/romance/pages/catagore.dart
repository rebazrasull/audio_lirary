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

class CategoriesRomance extends StatelessWidget {
  const CategoriesRomance({super.key});

  static const List<CategoryItem> _categories = [
    CategoryItem(
      title: 'Wired Love: A Romance of Dots and Dashes',
      subtitle: 'Ella Cheever Thayer',
      imageUrl:
          'https://cover.digitalbook.io/Wired_Love_A_Romance_of_Dots_and_Dashes.webp',
    ),
    CategoryItem(
      title: 'At Fault',
      subtitle: 'Kate Chopin',
      imageUrl:
          'https://www.digitalbook.io/ol/covers.openlibrary.org/b/id/11513765-L.jpg',
    ),
    CategoryItem(
      title: 'The Knave of Diamonds',
      subtitle: 'Ethel M. (Ethel May) Dell',
      imageUrl:
          'https://www.digitalbook.io/ol/covers.openlibrary.org/b/id/2808113-L.jpg',
    ),
       CategoryItem(
      title: 'Who Cares? A Story of Adolescence',
      subtitle: 'Cosmo Hamilton',
      imageUrl:
          'https://www.digitalbook.io/ol/covers.openlibrary.org/b/id/2751720-L.jpg',
    ),
       CategoryItem(
      title: 'Aucassin and Nicolete',
      subtitle: 'unknown',
      imageUrl:
          'https://www.digitalbook.io/ol/covers.openlibrary.org/b/id/4808473-L.jpg',
    ),
       CategoryItem(
      title: 'The Bond of Black',
      subtitle: 'William Le Queux',
      imageUrl:
          'https://www.digitalbook.io/ol/covers.openlibrary.org/b/id/8594082-L.jpg',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.brown,
      appBar: AppBar(
        title: const Text('Categories Romance'),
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
              color:Colors.brown.shade200,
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