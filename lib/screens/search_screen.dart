import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/product_model.dart';
import '../providers/cart_provider.dart';
import '../theme/app_theme.dart';
import 'product_detail_screen.dart';

class SearchScreen extends StatefulWidget {
  final VoidCallback? onBack;
  final CartProvider? cartProvider;

  const SearchScreen({super.key, this.onBack, this.cartProvider});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _controller = TextEditingController();
  final List<String> _recentSearches = [
    'Pleated Noir Gown',
    'Silk Blazer',
    'Leather Tote',
  ];
  bool _isTyping = false;
  List<Product> _results = [];

  final List<Map<String, String>> _trending = [
    {'label': 'Dresses', 'icon': '👗'},
    {'label': 'Outerwear', 'icon': '🧥'},
    {'label': 'Bags', 'icon': '👜'},
    {'label': 'Shoes', 'icon': '👠'},
  ];

  // Mirror the full catalog from ProductProvider
  final List<Product> _allProducts = [
    Product(
      id: 'w1',
      name: 'PLEATED NOIR GOWN',
      description: 'Soft inside, looks expensive, not see-through.',
      price: 9200,
      rating: 4.9,
      category: 'Woman',
      imageUrl: 'assets/images/product1.jpg',
      isFeatured: true,
      reviewCount: 26,
      isLocalAsset: true,
    ),
    Product(
      id: 'w2',
      name: 'STEAL POINTED PUMP',
      description: 'Soft faux leather, pointed toe, 3.5-inch heel.',
      price: 6000,
      rating: 4.8,
      category: 'Woman',
      imageUrl: 'assets/images/product2.jpg',
      isFeatured: true,
      reviewCount: 15,
      isLocalAsset: true,
    ),
    Product(
      id: 'w3',
      name: 'STEEL LEATHER TOTE',
      description: 'Genuine leather, soft but sturdy.',
      price: 7000,
      rating: 4.6,
      category: 'Woman',
      imageUrl: 'assets/images/product3.jpg',
      isFeatured: false,
      reviewCount: 10,
      isLocalAsset: true,
    ),
    Product(
      id: 'w4',
      name: 'SILK BLAZER',
      description: 'Real silk — soft, breathable, drapes beautifully.',
      price: 9000,
      rating: 5.0,
      category: 'Woman',
      imageUrl: 'assets/images/product4.jpg',
      isFeatured: true,
      reviewCount: 30,
      isLocalAsset: true,
    ),
    Product(
      id: 'w5',
      name: 'FLORAL MIDI DRESS',
      description: 'Lightweight chiffon with a delicate floral print.',
      price: 7500,
      rating: 4.7,
      category: 'Woman',
      imageUrl: 'https://images.unsplash.com/photo-1572804013309-59a88b7e92f1?w=400&q=80',
      isFeatured: false,
      reviewCount: 18,
      isLocalAsset: false,
    ),
    Product(
      id: 'w6',
      name: 'VELVET WRAP SKIRT',
      description: 'Rich velvet fabric with an adjustable wrap tie.',
      price: 5500,
      rating: 4.5,
      category: 'Woman',
      imageUrl: 'https://images.unsplash.com/photo-1594938298603-c8148c4b4a07?w=400&q=80',
      isFeatured: false,
      reviewCount: 12,
      isLocalAsset: false,
    ),
    Product(
      id: 'm1',
      name: 'CLASSIC SLIM FIT SUIT',
      description: 'Premium wool-blend fabric with a tailored slim fit.',
      price: 18500,
      rating: 4.9,
      category: 'Men',
      imageUrl: 'https://images.unsplash.com/photo-1507679799987-c73779587ccf?w=400&q=80',
      isFeatured: true,
      reviewCount: 42,
      isLocalAsset: false,
    ),
    Product(
      id: 'm2',
      name: 'OXFORD BUTTON-DOWN',
      description: 'Crisp 100% cotton Oxford weave, classic button-down collar.',
      price: 4200,
      rating: 4.7,
      category: 'Men',
      imageUrl: 'https://images.unsplash.com/photo-1596755094514-f87e34085b2c?w=400&q=80',
      isFeatured: true,
      reviewCount: 35,
      isLocalAsset: false,
    ),
    Product(
      id: 'm3',
      name: 'SLIM CHINO TROUSERS',
      description: 'Stretch cotton-twill blend, tapered leg, all-day comfort.',
      price: 5800,
      rating: 4.6,
      category: 'Men',
      imageUrl: 'https://images.unsplash.com/photo-1473966968600-fa801b869a1a?w=400&q=80',
      isFeatured: false,
      reviewCount: 28,
      isLocalAsset: false,
    ),
    Product(
      id: 'm4',
      name: 'LEATHER DERBY SHOE',
      description: 'Full-grain leather upper, cushioned insole, sleek rounded toe.',
      price: 8800,
      rating: 4.8,
      category: 'Men',
      imageUrl: 'https://images.unsplash.com/photo-1533867617858-e7b97e060509?w=400&q=80',
      isFeatured: true,
      reviewCount: 20,
      isLocalAsset: false,
    ),
    Product(
      id: 'm5',
      name: 'MERINO WOOL SWEATER',
      description: 'Extra-fine merino wool, naturally temperature-regulating.',
      price: 6500,
      rating: 4.9,
      category: 'Men',
      imageUrl: 'https://images.unsplash.com/photo-1578587018452-892bacefd3f2?w=400&q=80',
      isFeatured: false,
      reviewCount: 33,
      isLocalAsset: false,
    ),
    Product(
      id: 'm6',
      name: 'CANVAS WEEKEND BAG',
      description: 'Heavy-duty waxed canvas with genuine leather handles.',
      price: 7200,
      rating: 4.7,
      category: 'Men',
      imageUrl: 'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=400&q=80',
      isFeatured: false,
      reviewCount: 16,
      isLocalAsset: false,
    ),
  ];

  void _onSearch(String query) {
    setState(() {
      _isTyping = query.isNotEmpty;
      _results = _allProducts
          .where((p) => p.name.toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        if (widget.onBack != null) {
                          widget.onBack!();
                        } else {
                          Navigator.maybePop(context);
                        }
                      },
                      child: Container(
                        width: 40,
                        height: 40,
                        decoration: const BoxDecoration(
                          color: Colors.black87,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.arrow_back,
                            color: Colors.white, size: 18),
                      ),
                    ),
                    const Spacer(),
                    Text(
                      'SR FASHION',
                      style: GoogleFonts.playfairDisplay(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const Spacer(),
                    const SizedBox(width: 40),
                  ],
                ),
                const SizedBox(height: 20),
                TextField(
                  controller: _controller,
                  onChanged: _onSearch,
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    hintText: 'Search products...',
                    hintStyle: TextStyle(color: Colors.grey.shade400),
                    prefixIcon:
                        Icon(Icons.search, color: Colors.grey.shade400),
                    filled: true,
                    fillColor: Colors.grey[900],
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide.none,
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide:
                          const BorderSide(color: AppTheme.primaryRed),
                    ),
                    suffixIcon: _isTyping
                        ? IconButton(
                            icon: const Icon(Icons.clear,
                                color: Colors.white54),
                            onPressed: () {
                              _controller.clear();
                              _onSearch('');
                            },
                          )
                        : null,
                  ),
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
          Expanded(
            child: _isTyping
                ? _SearchResults(
                    results: _results,
                    cartProvider: widget.cartProvider,
                  )
                : _DefaultSearchView(
                    recentSearches: _recentSearches,
                    trending: _trending,
                    onRemove: (s) =>
                        setState(() => _recentSearches.remove(s)),
                    onClearAll: () =>
                        setState(() => _recentSearches.clear()),
                    onTap: (s) {
                      _controller.text = s;
                      _onSearch(s);
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _DefaultSearchView extends StatelessWidget {
  final List<String> recentSearches;
  final List<Map<String, String>> trending;
  final Function(String) onRemove;
  final VoidCallback onClearAll;
  final Function(String) onTap;

  const _DefaultSearchView({
    required this.recentSearches,
    required this.trending,
    required this.onRemove,
    required this.onClearAll,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (recentSearches.isNotEmpty) ...[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('RECENT SEARCHES',
                    style: GoogleFonts.lato(
                        fontWeight: FontWeight.w800,
                        fontSize: 13,
                        letterSpacing: 1,
                        color: Colors.white)),
                GestureDetector(
                  onTap: onClearAll,
                  child: Text('CLEAR ALL',
                      style: GoogleFonts.lato(
                          color: AppTheme.primaryRed,
                          fontWeight: FontWeight.w700,
                          fontSize: 13)),
                ),
              ],
            ),
            const SizedBox(height: 12),
            ...recentSearches.map(
              (s) => GestureDetector(
                onTap: () => onTap(s),
                child: Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.symmetric(
                      horizontal: 16, vertical: 14),
                  decoration: BoxDecoration(
                    color: Colors.grey[900],
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.history,
                          color: Colors.grey.shade400, size: 18),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(s,
                            style: GoogleFonts.lato(
                                fontSize: 15, color: Colors.white)),
                      ),
                      GestureDetector(
                        onTap: () => onRemove(s),
                        child: Icon(Icons.close,
                            size: 18, color: Colors.grey.shade400),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
          ],
          Text('TRENDING NOW',
              style: GoogleFonts.lato(
                  fontWeight: FontWeight.w800,
                  fontSize: 13,
                  letterSpacing: 1,
                  color: Colors.white)),
          const SizedBox(height: 12),
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 1.3,
            children: trending.map((t) {
              return Container(
                decoration: BoxDecoration(
                  color: Colors.grey[800],
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Stack(
                  children: [
                    Center(
                      child: Text(t['icon']!,
                          style: const TextStyle(fontSize: 40)),
                    ),
                    Positioned(
                      bottom: 12,
                      left: 12,
                      child: Text(
                        t['label']!,
                        style: GoogleFonts.lato(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                            fontSize: 16,
                            shadows: const [
                              Shadow(color: Colors.black54, blurRadius: 4)
                            ]),
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}

class _SearchResults extends StatelessWidget {
  final List<Product> results;
  final CartProvider? cartProvider;

  const _SearchResults({required this.results, this.cartProvider});

  @override
  Widget build(BuildContext context) {
    if (results.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.search_off, size: 64, color: Colors.grey.shade700),
            const SizedBox(height: 16),
            Text('No results found',
                style: GoogleFonts.lato(
                    color: Colors.grey.shade500, fontSize: 16)),
          ],
        ),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      itemCount: results.length,
      separatorBuilder: (_, __) =>
          Divider(height: 1, color: Colors.grey[800]),
      itemBuilder: (context, i) {
        final p = results[i];
        return ListTile(
          contentPadding: const EdgeInsets.symmetric(vertical: 8),
          leading: Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: Colors.grey[800],
              borderRadius: BorderRadius.circular(12),
              image: DecorationImage(
                image: p.isLocalAsset
                    ? AssetImage(p.imageUrl) as ImageProvider
                    : NetworkImage(p.imageUrl),
                fit: BoxFit.cover,
              ),
            ),
          ),
          title: Text(p.name,
              style: GoogleFonts.lato(
                  fontWeight: FontWeight.w600, color: Colors.white)),
          subtitle: Text('LKR ${p.price.toStringAsFixed(0)}',
              style:
                  GoogleFonts.lato(color: AppTheme.primaryRed)),
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => ProductDetailScreen(product: p),
            ),
          ),
        );
      },
    );
  }
}
