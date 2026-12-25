import 'package:audio_library/features/library/children/pages/categories_children.dart';
import 'package:audio_library/features/library/fantasy/pages/categories_fantasy.dart';
import 'package:audio_library/features/library/flcation/pages/categories_flcation.dart';
import 'package:audio_library/features/library/horror/pages/categories_horror.dart';
import 'package:audio_library/features/library/mystery/pages/categories_mystery.dart';
import 'package:audio_library/features/library/romance/pages/catagore.dart';
import 'package:flutter/material.dart';

class LibraryItem {
  final String title;
  final String imageUrl;
  final void Function(BuildContext context)? onTap;

  const LibraryItem({
    required this.title,
    required this.imageUrl,
    this.onTap,
  });
}

class LibraryScreen extends StatefulWidget {
  const LibraryScreen({super.key});

  @override
  State<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends State<LibraryScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  late final List<LibraryItem> _allItems = [
    LibraryItem(
      title: 'Romance',
      imageUrl:
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTdlfCm0kZWC8v8470aQboKDhZ0-DyL3207_cx1ZZTBKw&s=10',
      onTap: (context) {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) =>CategoriesRomance()), // Replace with RomancePage
        );
      },
    ),
    LibraryItem(
      title: 'Mystery',
      imageUrl:
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSzmRQb0GaVUQ0jXurg-cLrvIIBvDzfHM1se44U8knKXg&s=10',
      onTap: (context) {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) =>CategoriesMystery()), // Replace with MysteryPage
        );
      },
    ),
    LibraryItem(
      title: "Children's",
      imageUrl:
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQXL3Imx82reZnJ4-2lTnsM0LGc35gxixuE1kyO4tlYyw&s=10',
      onTap: (context) {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) =>CategoriesChildren()), // Replace with ChildrensPage
        );
      },
    ),
    LibraryItem(
      title: 'Horror',
      imageUrl:
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQDxBVrUP5yCCmeMYd7F2xsvUD3tXehLQR7_Dfs31V7Bg&s=10',
       onTap: (context) {
        Navigator.push(
          context,
           MaterialPageRoute(builder: (_) =>CategoriesHorror()), // Replace with HorrorPage
        );
      }
    ),
     LibraryItem(
      title: 'Fantasy',
      imageUrl:
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSAg1MRXtvzgoCbsYDMI4JS0MS1dwLqnbRQtpH7ysR0iQ&s=10',
           onTap: (context) {
        Navigator.push(
          context,
           MaterialPageRoute(builder: (_) =>CategoriesFantasy()), // Replace with FantasyPage
        );
      }
    ),
     LibraryItem(
      title: 'Fiction',
      imageUrl:
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSpiawFTWEuNnl4DKmgBop8_J8wMoqQaTifCHwQGuwW3A&s=10',
       onTap: (context) {
        Navigator.push(
          context,
           MaterialPageRoute(builder: (_) =>CategoriesFlcation()), // Replace with FlcationPage
        );
      }
    ),
     LibraryItem(
      title: 'Classics',
      imageUrl:
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRBVCEwF60f9QM2Z6vfrgRCIugxgPTaCdDxrqRmFdhXug&s=10',
           onTap: (context) {
        Navigator.push(
          context,
           MaterialPageRoute(builder: (_) =>CategoriesRomance()), // Replace with ChildrensPage
        );
      }
    ),
  ];

  List<LibraryItem> get _filteredItems {
    final query = _searchQuery.trim().toLowerCase();
    if (query.isEmpty) return _allItems;
    return _allItems
        .where((item) => item.title.toLowerCase().contains(query))
        .toList();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final items = _filteredItems;

    return Scaffold(
      backgroundColor: Colors.brown[900],
      appBar: AppBar(
        backgroundColor: Colors.brown[300],
        title: const Text('Library'),
        centerTitle: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: () {
              // TODO: Add sorting or filtering options
            },
          ),
          IconButton(
            icon: const Icon(Icons.more_vert),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: _searchController,
              onChanged: (value) {
                setState(() {
                  _searchQuery = value;
                });
              },
              decoration: InputDecoration(
                hintText: 'Search genre...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchQuery.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _searchController.clear();
                          setState(() {
                            _searchQuery = '';
                          });
                        },
                      )
                    : null,
                filled: true,
                fillColor: Colors.brown[50],
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(horizontal: 16),
              ),
            ),
          ),
          Expanded(
            child: items.isEmpty
                ? const Center(
                    child: Text(
                      'No matching genres found',
                      style: TextStyle(color: Colors.white70, fontSize: 16),
                    ),
                  )
                : GridView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 12.0),
                    itemCount: items.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 2.0,
                    ),
                    itemBuilder: (BuildContext context, int index) {
                      final item = items[index];
                      return Card(
                        clipBehavior: Clip.antiAlias,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: InkWell(
                          onTap: item.onTap == null
                              ? null
                              : () => item.onTap!(context),
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              Image.network(
                                item.imageUrl,
                                fit: BoxFit.cover,
                                loadingBuilder:
                                    (context, child, loadingProgress) {
                                  if (loadingProgress == null) return child;
                                  return const Center(
                                    child: CircularProgressIndicator(),
                                  );
                                },
                                errorBuilder: (context, error, stackTrace) {
                                  return Container(
                                    color: Colors.brown[200],
                                    child: const Center(
                                      child: Icon(Icons.broken_image, size: 36),
                                    ),
                                  );
                                },
                              ),
                              DecoratedBox(
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                    colors: [
                                      Colors.transparent,
                                      Colors.black.withValues(alpha: 0.7),
                                    ],
                                  ),
                                ),
                              ),
                              Positioned(
                                bottom: 10,
                                left: 12,
                                right: 12,
                                child: Text(
                                  item.title,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}