import 'package:flutter/material.dart';
import '../models/product_model.dart';

class ProductProvider extends ChangeNotifier {
  List<Product> _products = [];
  bool _isLoading = false;

  List<Product> get products => _products;
  bool get isLoading => _isLoading;

  ProductProvider() {
    _loadProducts();
  }

  void _loadProducts() {
    _isLoading = true;
    notifyListeners();

    _products = [
      // ── WOMEN ────────────────────────────────────────────────
      Product(
        id: 'w1',
        name: 'PLEATED NOIR GOWN',
        description:
            '95% polyester & 5% spandex — soft inside, looks expensive, '
            'not see-through, and holds its pleats all night long.',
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
        description:
            'Soft faux leather, pointed toe, 3.5-inch heel that actually '
            'feels stable — all-day comfort without sacrificing style.',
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
        description:
            'Genuine leather that is soft but sturdy — fits a 15" laptop '
            'with room for all your everyday essentials.',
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
        description:
            'Real silk — soft, breathable, and drapes beautifully. '
            'Pairs effortlessly with trousers or a pencil skirt.',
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
        description:
            'Lightweight chiffon with a delicate floral print. '
            'Fitted bodice and flowy skirt — perfect for any occasion.',
        price: 7500,
        rating: 4.7,
        category: 'Woman',
        imageUrl:
            'https://images.unsplash.com/photo-1572804013309-59a88b7e92f1?w=400&q=80',
        isFeatured: false,
        reviewCount: 18,
        isLocalAsset: false,
      ),
      Product(
        id: 'w6',
        name: 'VELVET WRAP SKIRT',
        description:
            'Rich velvet fabric with an adjustable wrap tie. '
            'Flattering A-line silhouette in deep emerald green.',
        price: 5500,
        rating: 4.5,
        category: 'Woman',
        imageUrl:
            'https://images.unsplash.com/photo-1594938298603-c8148c4b4a07?w=400&q=80',
        isFeatured: false,
        reviewCount: 12,
        isLocalAsset: false,
      ),

      // ── MEN ──────────────────────────────────────────────────
      Product(
        id: 'm1',
        name: 'CLASSIC SLIM FIT SUIT',
        description:
            'Premium wool-blend fabric with a tailored slim fit. '
            'Two-button closure, notch lapel — boardroom to banquet ready.',
        price: 18500,
        rating: 4.9,
        category: 'Men',
        imageUrl:
            'https://images.unsplash.com/photo-1507679799987-c73779587ccf?w=400&q=80',
        isFeatured: true,
        reviewCount: 42,
        isLocalAsset: false,
      ),
      Product(
        id: 'm2',
        name: 'OXFORD BUTTON-DOWN',
        description:
            'Crisp 100% cotton Oxford weave. Classic button-down collar, '
            'chest pocket, and a clean relaxed fit for every day.',
        price: 4200,
        rating: 4.7,
        category: 'Men',
        imageUrl:
            'https://images.unsplash.com/photo-1596755094514-f87e34085b2c?w=400&q=80',
        isFeatured: true,
        reviewCount: 35,
        isLocalAsset: false,
      ),
      Product(
        id: 'm3',
        name: 'SLIM CHINO TROUSERS',
        description:
            'Stretch cotton-twill blend for all-day comfort. '
            'Clean lines and a tapered leg that looks sharp every time.',
        price: 5800,
        rating: 4.6,
        category: 'Men',
        imageUrl:
            'https://images.unsplash.com/photo-1473966968600-fa801b869a1a?w=400&q=80',
        isFeatured: false,
        reviewCount: 28,
        isLocalAsset: false,
      ),
      Product(
        id: 'm4',
        name: 'LEATHER DERBY SHOE',
        description:
            'Full-grain leather upper with a cushioned insole and '
            'leather sole. Classic open lacing and a sleek rounded toe.',
        price: 8800,
        rating: 4.8,
        category: 'Men',
        imageUrl:
            'https://images.unsplash.com/photo-1533867617858-e7b97e060509?w=400&q=80',
        isFeatured: true,
        reviewCount: 20,
        isLocalAsset: false,
      ),
      Product(
        id: 'm5',
        name: 'MERINO WOOL SWEATER',
        description:
            'Extra-fine merino wool — naturally temperature-regulating, '
            'super soft, and machine washable. Ribbed cuffs and hem.',
        price: 6500,
        rating: 4.9,
        category: 'Men',
        imageUrl:
            'https://images.unsplash.com/photo-1578587018452-892bacefd3f2?w=400&q=80',
        isFeatured: false,
        reviewCount: 33,
        isLocalAsset: false,
      ),
      Product(
        id: 'm6',
        name: 'CANVAS WEEKEND BAG',
        description:
            'Heavy-duty waxed canvas with genuine leather handles '
            'and base. Spacious main compartment with a zip pocket.',
        price: 7200,
        rating: 4.7,
        category: 'Men',
        imageUrl:
            'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=400&q=80',
        isFeatured: false,
        reviewCount: 16,
        isLocalAsset: false,
      ),
    ];

    _isLoading = false;
    notifyListeners();
  }
}
