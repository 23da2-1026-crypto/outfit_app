import 'package:cloud_firestore/cloud_firestore.dart' hide Order;
import '../models/user_model.dart';
import '../models/product_model.dart';
import '../models/cart_model.dart';
import '../models/order_model.dart';

class FirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // --- Products ---
  Stream<List<Product>> getProductsStream() {
    return _firestore.collection('products').snapshots().map((snapshot) {
      return snapshot.docs
          .map((doc) => Product.fromMap(doc.data(), doc.id))
          .toList();
    });
  }

  // --- User Profile ---
  Future<void> updateUserProfile({
    required String userId,
    String? name,
    String? phone,
    String? address,
  }) async {
    final docRef = _firestore.collection('users').doc(userId);
    final data = <String, dynamic>{};
    if (name != null) data['name'] = name;
    if (phone != null) data['phone'] = phone;
    if (address != null) data['address'] = address;
    
    await docRef.set(data, SetOptions(merge: true));
  }

  Stream<AppUser?> getUserProfileStream(String userId) {
    return _firestore.collection('users').doc(userId).snapshots().map((doc) {
      if (!doc.exists || doc.data() == null) return null;
      return AppUser.fromMap(doc.data()!, doc.id);
    });
  }

  // --- Cart ---
  Stream<List<CartItem>> getUserCartStream(String userId) {
    return _firestore
        .collection('users')
        .doc(userId)
        .collection('cart')
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map((doc) => CartItem.fromMap(doc.data(), doc.id))
          .toList();
    });
  }

  Future<void> addToCart(String userId, CartItem item) async {
    final cartRef = _firestore.collection('users').doc(userId).collection('cart');
    // Check if product with same size already exists
    final query = await cartRef
        .where('productId', isEqualTo: item.productId)
        .where('size', isEqualTo: item.size)
        .get();
        
    if (query.docs.isNotEmpty) {
      // Update quantity
      final docId = query.docs.first.id;
      final currentQuantity = query.docs.first.data()['quantity'] ?? 0;
      await cartRef.doc(docId).update({'quantity': currentQuantity + item.quantity});
    } else {
      // Add new
      await cartRef.add(item.toMap());
    }
  }

  Future<void> updateCartItemQuantity(String userId, String cartItemId, int quantity) async {
    final docRef = _firestore.collection('users').doc(userId).collection('cart').doc(cartItemId);
    await docRef.update({'quantity': quantity});
  }

  Future<void> removeFromCart(String userId, String cartItemId) async {
    final docRef = _firestore.collection('users').doc(userId).collection('cart').doc(cartItemId);
    await docRef.delete();
  }

  Future<void> clearCart(String userId) async {
    final cartRef = _firestore.collection('users').doc(userId).collection('cart');
    final snapshot = await cartRef.get();
    for (final doc in snapshot.docs) {
      await doc.reference.delete();
    }
  }

  // --- Orders ---
  Stream<List<Order>> getUserOrdersStream(String userId) {
    return _firestore
        .collection('orders')
        .where('userId', isEqualTo: userId)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map((doc) => Order.fromMap(doc.data(), doc.id))
          .toList();
    });
  }
}
