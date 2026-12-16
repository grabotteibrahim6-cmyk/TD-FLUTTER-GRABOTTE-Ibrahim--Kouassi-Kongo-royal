import 'package:flutter/material.dart';

class Article {
  final String nom;
  final int prix;
  final IconData icone;
  final List<Color> couleurs;
  const Article(this.nom, this.prix, this.icone, this.couleurs);
}

const articles = [
  Article('Ordinateur portable', 350000, Icons.laptop_mac,
      [Color(0xFF6A11CB), Color(0xFF2575FC)]),
  Article('Smartphone', 120000, Icons.smartphone,
      [Color(0xFFFF512F), Color(0xFFDD2476)]),
  Article('Casque audio', 25000, Icons.headphones,
      [Color(0xFF11998E), Color(0xFF38EF7D)]),
];

class ProductListScreen extends StatefulWidget {
  const ProductListScreen({super.key});

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  final Set<String> favoris = {};
  int panier = 0;

  void ajouter(Article a) {
    setState(() => panier++);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(
        content: Text('${a.nom} ajouté au panier'),
        backgroundColor: a.couleurs.first,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 1),
      ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F0FF),
      appBar: AppBar(
        title: const Text('Ma Boutique',
            style: TextStyle(fontWeight: FontWeight.bold)),
        foregroundColor: Colors.white,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
                colors: [Color(0xFF8E2DE2), Color(0xFFFF6A88)]),
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 20),
            child: Badge(
              label: Text('$panier'),
              child: const Icon(Icons.shopping_cart),
            ),
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: articles.length,
        itemBuilder: (context, index) => carte(articles[index], index),
      ),
    );
  }

  Widget carte(Article a, int index) {
    final favori = favoris.contains(a.nom);

    // Effet d'apparition : la carte glisse et devient visible
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: Duration(milliseconds: 500 + index * 250),
      curve: Curves.easeOut,
      builder: (context, v, child) => Opacity(
        opacity: v,
        child: Transform.translate(
          offset: Offset(0, 50 * (1 - v)),
          child: child,
        ),
      ),
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(22),
          gradient: LinearGradient(colors: a.couleurs),
          boxShadow: [
            BoxShadow(
              color: a.couleurs.first.withAlpha(100),
              blurRadius: 14,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          child: ListTile(
            contentPadding: const EdgeInsets.all(16),
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(22)),
            onTap: () => ajouter(a),
            leading: CircleAvatar(
              radius: 28,
              backgroundColor: Colors.white,
              child: Icon(a.icone, color: a.couleurs.first, size: 30),
            ),
            title: Text(a.nom,
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 19,
                    fontWeight: FontWeight.bold)),
            subtitle: Text('${a.prix} FCFA',
                style: const TextStyle(color: Colors.white, fontSize: 16)),
            trailing: IconButton(
              onPressed: () => setState(() {
                favori ? favoris.remove(a.nom) : favoris.add(a.nom);
              }),
              // Effet de zoom sur le cœur
              icon: AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                transitionBuilder: (child, anim) =>
                    ScaleTransition(scale: anim, child: child),
                child: Icon(
                  favori ? Icons.favorite : Icons.favorite_border,
                  key: ValueKey(favori),
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}