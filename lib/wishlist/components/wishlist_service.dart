class WishlistService {
  static final List<int> _wishlist = [];

  static bool isWishlisted(int id) => _wishlist.contains(id);

  static void add(int id) {
    if (!_wishlist.contains(id)) {
      _wishlist.add(id);
    }
  }

  static void remove(int id) {
    _wishlist.remove(id);
  }

  static void toggle(int id) {
    if (_wishlist.contains(id)) {
      _wishlist.remove(id);
    } else {
      _wishlist.add(id);
    }
  }

  static List<int> get products => _wishlist;
}
