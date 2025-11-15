import 'package:flutter/material.dart';

// --- 1. Model Data Produk ---
class Product {
  final String name;
  final String imageUrl;
  final String price;
  final String category;
  final Color color;
  final double rating;

  Product(this.name, this.imageUrl, this.price, this.category, this.color, this.rating);
}

// Data dummy dengan gambar placeholder
final List<Product> dummyProducts = [
  Product('Kopi Espresso', 'https://images.unsplash.com/photo-1511920170033-f8396924c348?w=400', 'Rp 25.000', 'Minuman', Colors.brown, 4.8),
  Product('T-Shirt Premium', 'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=400', 'Rp 150.000', 'Fashion', Colors.indigo, 4.5),
  Product('Headphone ANC', 'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=400', 'Rp 899.000', 'Elektronik', Colors.deepPurple, 4.9),
  Product('Smartwatch X', 'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=400', 'Rp 1.200.000', 'Elektronik', Colors.blue, 4.7),
  Product('Mie Instan Jumbo', 'https://images.unsplash.com/photo-1569718212165-3a8278d5f624?w=400', 'Rp 3.500', 'Makanan', Colors.orange, 4.3),
  Product('Buku Self-Help', 'https://images.unsplash.com/photo-1544947950-fa07a98d237f?w=400', 'Rp 75.000', 'Buku', Colors.teal, 4.6),
  Product('Mouse Wireless', 'https://images.unsplash.com/photo-1527864550417-7fd91fc51a46?w=400', 'Rp 180.000', 'Elektronik', Colors.pink, 4.4),
  Product('Sepatu Lari', 'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=400', 'Rp 450.000', 'Olahraga', Colors.red, 4.8),
  Product('Kamera DSLR', 'https://images.unsplash.com/photo-1516035069371-29a1b244cc32?w=400', 'Rp 5.500.000', 'Elektronik', Colors.blueGrey, 4.9),
  Product('Tas Ransel', 'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=400', 'Rp 320.000', 'Fashion', Colors.green, 4.5),
  Product('Parfum Luxury', 'https://images.unsplash.com/photo-1541643600914-78b084683601?w=400', 'Rp 850.000', 'Kecantikan', Colors.purple, 4.7),
  Product('Keyboard Gaming', 'https://images.unsplash.com/photo-1587829741301-dc798b83add3?w=400', 'Rp 650.000', 'Elektronik', Colors.cyan, 4.6),
];

// --- 2. Widget Item Grid Produk dengan Animasi ---
class ProductGridItem extends StatefulWidget {
  final Product product;

  const ProductGridItem({Key? key, required this.product}) : super(key: key);

  @override
  State<ProductGridItem> createState() => _ProductGridItemState();
}

class _ProductGridItemState extends State<ProductGridItem> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  bool _isFavorite = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _controller.forward(),
      onTapUp: (_) {
        _controller.reverse();
        Future.delayed(const Duration(milliseconds: 100), () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('${widget.product.name} ditambahkan ke keranjang!'),
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              backgroundColor: widget.product.color,
              duration: const Duration(seconds: 2),
            ),
          );
        });
      },
      onTapCancel: () => _controller.reverse(),
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16.0),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Colors.white,
                widget.product.color.withOpacity(0.05),
              ],
            ),
            boxShadow: [
              BoxShadow(
                color: widget.product.color.withOpacity(0.15),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16.0),
            child: Stack(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    // Gambar Produk
                    Expanded(
                      flex: 3,
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              widget.product.color.withOpacity(0.1),
                              widget.product.color.withOpacity(0.05),
                            ],
                          ),
                        ),
                        child: ClipRRect(
                          child: Image.network(
                            widget.product.imageUrl,
                            fit: BoxFit.cover,
                            width: double.infinity,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                color: widget.product.color.withOpacity(0.1),
                                child: Icon(
                                  Icons.image_not_supported,
                                  size: 48,
                                  color: widget.product.color.withOpacity(0.5),
                                ),
                              );
                            },
                            loadingBuilder: (context, child, loadingProgress) {
                              if (loadingProgress == null) return child;
                              return Container(
                                alignment: Alignment.center,
                                child: CircularProgressIndicator(
                                  value: loadingProgress.expectedTotalBytes != null
                                      ? loadingProgress.cumulativeBytesLoaded /
                                          loadingProgress.expectedTotalBytes!
                                      : null,
                                  strokeWidth: 2,
                                  color: widget.product.color,
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                    ),
                    
                    // Detail Produk
                    Expanded(
                      flex: 2,
                      child: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            // Kategori
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: widget.product.color.withOpacity(0.15),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                widget.product.category,
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  color: widget.product.color,
                                ),
                              ),
                            ),
                            const SizedBox(height: 6),

                            // Nama Produk
                            Text(
                              widget.product.name,
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 14,
                                color: Colors.black87,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const Spacer(),

                            // Rating dan Harga
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                // Rating
                                Row(
                                  children: [
                                    const Icon(Icons.star, size: 14, color: Colors.amber),
                                    const SizedBox(width: 3),
                                    Text(
                                      widget.product.rating.toString(),
                                      style: const TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.black54,
                                      ),
                                    ),
                                  ],
                                ),
                                // Harga
                                Flexible(
                                  child: Text(
                                    widget.product.price,
                                    style: TextStyle(
                                      fontWeight: FontWeight.w800,
                                      fontSize: 13,
                                      color: widget.product.color,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                
                // Tombol Favorite di pojok kanan atas
                Positioned(
                  top: 8,
                  right: 8,
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        _isFavorite = !_isFavorite;
                      });
                    },
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 8,
                          ),
                        ],
                      ),
                      child: Icon(
                        _isFavorite ? Icons.favorite : Icons.favorite_border,
                        size: 18,
                        color: _isFavorite ? Colors.red : Colors.grey,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// --- 3. Widget Layar Utama ---
class ProductGridScreen extends StatefulWidget {
  const ProductGridScreen({Key? key}) : super(key: key);

  @override
  State<ProductGridScreen> createState() => _ProductGridScreenState();
}

class _ProductGridScreenState extends State<ProductGridScreen> {
  String _selectedCategory = 'Semua';
  
  List<String> get categories {
    final cats = dummyProducts.map((p) => p.category).toSet().toList();
    cats.insert(0, 'Semua');
    return cats;
  }
  
  List<Product> get filteredProducts {
    if (_selectedCategory == 'Semua') {
      return dummyProducts;
    }
    return dummyProducts.where((p) => p.category == _selectedCategory).toList();
  }

  // Fungsi untuk menentukan jumlah kolom berdasarkan lebar layar
  int _getCrossAxisCount(double width) {
    if (width > 1400) return 6;
    if (width > 1100) return 5;
    if (width > 800) return 4;
    if (width > 600) return 3;
    return 2;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: LayoutBuilder(
        builder: (context, constraints) {
          final crossAxisCount = _getCrossAxisCount(constraints.maxWidth);
          
          return CustomScrollView(
            slivers: [
              // App Bar dengan Gradien
              SliverAppBar(
                expandedHeight: 120,
                floating: false,
                pinned: true,
                flexibleSpace: FlexibleSpaceBar(
                  title: const Text(
                    'Katalog Produk',
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 22,
                    ),
                  ),
                  background: Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [Colors.teal, Colors.cyan],
                      ),
                    ),
                  ),
                ),
              ),
              
              // Filter Kategori
              SliverToBoxAdapter(
                child: Center(
                  child: Container(
                    constraints: const BoxConstraints(maxWidth: 1400),
                    height: 60,
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemCount: categories.length,
                      itemBuilder: (context, index) {
                        final category = categories[index];
                        final isSelected = category == _selectedCategory;
                        return Padding(
                          padding: const EdgeInsets.only(right: 10),
                          child: FilterChip(
                            label: Text(category),
                            selected: isSelected,
                            onSelected: (selected) {
                              setState(() {
                                _selectedCategory = category;
                              });
                            },
                            backgroundColor: Colors.white,
                            selectedColor: Colors.teal,
                            labelStyle: TextStyle(
                              color: isSelected ? Colors.white : Colors.black87,
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                            ),
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                            elevation: isSelected ? 4 : 0,
                            shadowColor: Colors.teal.withOpacity(0.3),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ),
              
              // Grid Produk dengan Max Width untuk Desktop
              SliverToBoxAdapter(
                child: Center(
                  child: Container(
                    constraints: const BoxConstraints(maxWidth: 1400),
                    padding: const EdgeInsets.all(16.0),
                    child: GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: crossAxisCount,
                        crossAxisSpacing: 16.0,
                        mainAxisSpacing: 16.0,
                        childAspectRatio: 0.75,
                      ),
                      itemCount: filteredProducts.length,
                      itemBuilder: (context, index) {
                        return ProductGridItem(product: filteredProducts[index]);
                      },
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
      
      // Floating Action Button
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Keranjang belanja dibuka!'),
              behavior: SnackBarBehavior.floating,
            ),
          );
        },
        icon: const Icon(Icons.shopping_cart),
        label: const Text('Keranjang'),
        backgroundColor: Colors.teal,
      ),
    );
  }
}

// --- 4. Fungsi Main ---
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Elegant Product Grid',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.teal,
        visualDensity: VisualDensity.adaptivePlatformDensity,
        fontFamily: 'Roboto',
      ),
      home: const ProductGridScreen(),
    );
  }
}