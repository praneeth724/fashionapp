import '../models/product.dart';

final List<Product> mockProducts = [
  Product(
    id: 'p001',
    name: 'Camel Wool Atelier Coat',
    brand: 'Signature Series',
    category: 'Ready-to-wear',
    price: 1250,
    imageUrl:
        'https://images.unsplash.com/photo-1539109136881-3be0616acf4b?w=600&q=80',
    additionalImages: [
      'https://images.unsplash.com/photo-1551488831-00ddcb6c6bd3?w=600&q=80',
      'https://images.unsplash.com/photo-1509631179647-0177331693ae?w=600&q=80',
    ],
    description:
        'Hand-crafted in our Milan atelier, this structured wool coat features clean lines and an impeccable drape. A testament to quiet luxury and enduring style.',
    sizes: ['XS', 'S', 'M', 'L', 'XL'],
    colors: ['#C8A96E', '#1A1A1A', '#FFFFFF'],
    isLimited: true,
    rating: 4.8,
    reviewCount: 128,
  ),
  Product(
    id: 'p002',
    name: 'Sculpted Silk Trousers',
    brand: 'Modernism',
    category: 'Ready-to-wear',
    price: 890,
    imageUrl:
        'https://images.unsplash.com/photo-1594938298603-c8148c4dae35?w=600&q=80',
    additionalImages: [
      'https://images.unsplash.com/photo-1506629082955-511b1aa562c8?w=600&q=80',
    ],
    description:
        'Elevated silk trousers with a sculptural silhouette. The fluid drape and wide leg create an effortlessly modern aesthetic that moves beautifully.',
    sizes: ['XS', 'S', 'M', 'L'],
    colors: ['#E8D5B7', '#2C2C2C'],
    isNew: true,
    rating: 4.6,
    reviewCount: 74,
  ),
  Product(
    id: 'p003',
    name: 'Handcrafted Calfskin Loafer',
    brand: 'Accessories',
    category: 'Footwear',
    price: 640,
    imageUrl:
        'https://images.unsplash.com/photo-1543163521-1bf539c55dd2?w=600&q=80',
    additionalImages: [
      'https://images.unsplash.com/photo-1560769629-975ec94e6a86?w=600&q=80',
    ],
    description:
        'Meticulously hand-stitched in Florence using the finest calfskin leather. A modern classic that improves with age.',
    sizes: ['EU 38', 'EU 39', 'EU 40', 'EU 41', 'EU 42', 'EU 43'],
    colors: ['#8B6914', '#1A1A1A'],
    rating: 4.9,
    reviewCount: 205,
  ),
  Product(
    id: 'p004',
    name: 'Atelier Silk Draped Gown',
    brand: 'Haute Collection',
    category: 'Ready-to-wear',
    price: 1240,
    imageUrl:
        'https://images.unsplash.com/photo-1515886657613-9f3515b0c78f?w=600&q=80',
    additionalImages: [
      'https://images.unsplash.com/photo-1469334031218-e382a71b716b?w=600&q=80',
      'https://images.unsplash.com/photo-1490481651871-ab68de25d43d?w=600&q=80',
    ],
    description:
        'Hand-crafted in our Milan atelier, this silk draped gown features an asymmetrical hemline and a delicate cowl neckline. A testament to fluid architecture and organic movement.',
    sizes: ['XS', 'S', 'M', 'L'],
    colors: ['#E5D3B3', '#1A1A1A', '#FFFFFF'],
    isNew: true,
    rating: 4.7,
    reviewCount: 53,
  ),
  Product(
    id: 'p005',
    name: 'Sculptural Tote',
    brand: 'Vachetta Leather',
    category: 'Accessories',
    price: 890,
    imageUrl:
        'https://images.unsplash.com/photo-1548036328-c9fa89d128fa?w=600&q=80',
    additionalImages: [
      'https://images.unsplash.com/photo-1566150905458-1bf1fc113f0d?w=600&q=80',
    ],
    description:
        'Structured tote in natural Vachetta leather. Features a sculptural base and polished gold hardware that develops a beautiful patina over time.',
    sizes: ['One Size'],
    colors: ['#C8A96E', '#1A1A1A'],
    rating: 4.8,
    reviewCount: 167,
  ),
  Product(
    id: 'p006',
    name: 'Arc Sandal',
    brand: 'Minimalist Footwear',
    category: 'Footwear',
    price: 420,
    imageUrl:
        'https://images.unsplash.com/photo-1603487742131-4160ec999306?w=600&q=80',
    additionalImages: [],
    description:
        'Architectural sandal with a single curved leather strap. Minimalist design that complements any ensemble with understated elegance.',
    sizes: ['EU 36', 'EU 37', 'EU 38', 'EU 39', 'EU 40', 'EU 41'],
    colors: ['#C8A96E', '#1A1A1A', '#FFFFFF'],
    rating: 4.5,
    reviewCount: 89,
  ),
  Product(
    id: 'p007',
    name: 'Cashmere Relaxed Knit',
    brand: 'Organic Cashmere',
    category: 'Ready-to-wear',
    price: 550,
    imageUrl:
        'https://images.unsplash.com/photo-1576566588028-4147f3842f27?w=600&q=80',
    additionalImages: [],
    description:
        'Ultra-soft relaxed knit crafted from 100% Grade-A Mongolian cashmere. Oversized fit with ribbed cuffs and hem for a cocooned, luxurious feel.',
    sizes: ['XS/S', 'M/L', 'XL/XXL'],
    colors: ['#F5EFE0', '#C8A96E', '#8B8B8B'],
    rating: 4.9,
    reviewCount: 312,
  ),
  Product(
    id: 'p008',
    name: 'Fluid Silk Dress',
    brand: 'Modernism',
    category: 'Ready-to-wear',
    price: 720,
    imageUrl:
        'https://images.unsplash.com/photo-1585487000160-6ebcfceb0d03?w=600&q=80',
    additionalImages: [],
    description:
        'Effortless silk dress that moves beautifully with every step. Features a subtle bias cut and delicate spaghetti straps for an ethereal silhouette.',
    sizes: ['XS', 'S', 'M', 'L'],
    colors: ['#1A1A4E', '#E5D3B3'],
    isNew: true,
    rating: 4.7,
    reviewCount: 44,
  ),
  Product(
    id: 'p009',
    name: 'Orbit Hoops',
    brand: '18k Gold Plated',
    category: 'Accessories',
    price: 180,
    imageUrl:
        'https://images.unsplash.com/photo-1535632066927-ab7c9ab60908?w=600&q=80',
    additionalImages: [],
    description:
        'Sculptural hoop earrings in 18k gold-plated sterling silver. Lightweight and comfortable for all-day wear with a modern architectural twist.',
    sizes: ['One Size'],
    colors: ['#D5AF37'],
    rating: 4.6,
    reviewCount: 228,
  ),
  Product(
    id: 'p010',
    name: 'Wide-Leg Trouser',
    brand: 'Pleated Wool',
    category: 'Ready-to-wear',
    price: 380,
    imageUrl:
        'https://images.unsplash.com/photo-1594938298603-c8148c4dae35?w=600&q=80',
    additionalImages: [],
    description:
        'High-waisted wide-leg trousers in a fine pleated wool blend. Precise tailoring with a relaxed, confident silhouette.',
    sizes: ['XS', 'S', 'M', 'L', 'XL'],
    colors: ['#4A4A4A', '#1A1A1A', '#C8A96E'],
    rating: 4.4,
    reviewCount: 96,
  ),
  Product(
    id: 'p011',
    name: 'Atelier Box Bag',
    brand: 'Noir Collection',
    category: 'Accessories',
    price: 2800,
    imageUrl:
        'https://images.unsplash.com/photo-1584917865442-de89df76afd3?w=600&q=80',
    additionalImages: [],
    description:
        'Structured box bag in polished saffiano leather with signature gold hardware. A bold architectural statement that elevates every look.',
    sizes: ['One Size'],
    colors: ['#1A1A1A', '#8B6914'],
    isLimited: true,
    rating: 4.9,
    reviewCount: 37,
  ),
  Product(
    id: 'p012',
    name: 'Silk Pleated Midi',
    brand: 'Ready-to-wear',
    category: 'Ready-to-wear',
    price: 1250,
    imageUrl:
        'https://images.unsplash.com/photo-1509631179647-0177331693ae?w=600&q=80',
    additionalImages: [],
    description:
        'Champagne silk midi dress with delicate knife pleating throughout. A masterclass in feminine tailoring with a modern sensibility.',
    sizes: ['XS', 'S', 'M', 'L'],
    colors: ['#E8D5B7', '#FFFFFF'],
    isNew: true,
    rating: 4.8,
    reviewCount: 61,
  ),
];

List<Product> getProductsByCategory(String category) {
  if (category == 'All' || category == 'All Items') return mockProducts;
  return mockProducts.where((p) => p.category == category).toList();
}

final List<String> categories = [
  'All Items',
  'Ready-to-wear',
  'Accessories',
  'Footwear',
];

final List<Map<String, dynamic>> homeCategories = [
  {'label': 'Men', 'icon': 'man'},
  {'label': 'Women', 'icon': 'woman'},
  {'label': 'Kids', 'icon': 'child_care'},
  {'label': 'Accessories', 'icon': 'diamond'},
];
