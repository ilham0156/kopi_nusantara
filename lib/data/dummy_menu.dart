import '../models/menu_item.dart';

const _u = 'https://images.unsplash.com/';

const List<String> menuCategories = ['Semua', 'Kopi', 'Non-Kopi', 'Makanan'];

const List<MenuItem> dummyMenu = [
  MenuItem(
    id: 1,
    name: 'Kopi Susu Gula Aren',
    category: 'Kopi',
    description: 'Espresso, susu segar, dan gula aren Jawa.',
    price: 24000,
    rating: 4.8,
    imageUrl: '${_u}photo-1461023058943-07fcbe16d735?w=500',
  ),
  MenuItem(
    id: 2,
    name: 'Cappuccino',
    category: 'Kopi',
    description: 'Busa susu lembut di atas double shot.',
    price: 28000,
    rating: 4.7,
    imageUrl: '${_u}photo-1572442388796-11668a67e53d?w=500',
  ),
  MenuItem(
    id: 3,
    name: 'V60 Gayo',
    category: 'Kopi',
    description: 'Seduh manual biji Gayo, rasa buah dan floral.',
    price: 32000,
    rating: 4.9,
    imageUrl: '${_u}photo-1509042239860-f550ce710b93?w=500',
  ),
  MenuItem(
    id: 4,
    name: 'Matcha Latte',
    category: 'Non-Kopi',
    description: 'Matcha dengan susu oat, tidak terlalu manis.',
    price: 30000,
    rating: 4.6,
    imageUrl: '${_u}photo-1536256263959-770b48d82b0a?w=500',
  ),
  MenuItem(
    id: 5,
    name: 'Cokelat Panas',
    category: 'Non-Kopi',
    description: 'Cokelat Bali pekat dengan sentuhan garam laut.',
    price: 26000,
    rating: 4.5,
    imageUrl: '${_u}photo-1542990253-0d0f5be5f0ed?w=500',
  ),
  MenuItem(
    id: 6,
    name: 'Croissant Butter',
    category: 'Makanan',
    description: 'Renyah di luar, berlapis lembut di dalam.',
    price: 22000,
    rating: 4.7,
    imageUrl: '${_u}photo-1555507036-ab1f4038808a?w=500',
  ),
  MenuItem(
    id: 7,
    name: 'Roti Bakar Cokelat',
    category: 'Makanan',
    description: 'Roti tebal, cokelat leleh, taburan keju.',
    price: 19000,
    rating: 4.4,
    imageUrl: '${_u}photo-1484723091739-30a097e8f929?w=500',
  ),
  MenuItem(
    id: 8,
    name: 'Es Teh Tarik',
    category: 'Non-Kopi',
    description: 'Teh pekat dengan susu, disajikan dingin.',
    price: 18000,
    rating: 4.3,
    imageUrl: '${_u}photo-1556679343-c7306c1976bc?w=500',
  ),
];