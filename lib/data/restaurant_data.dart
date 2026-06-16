import '../models/restaurant.dart';

const List<Restaurant> restaurants = [
  Restaurant(
    id: 'r1',
    name: 'Burger House',
    image:
        'https://images.unsplash.com/photo-1555396273-367ea4eb4db5?auto=format&fit=crop&w=900&q=80',
    address: 'Jl. Sudirman No. 12, Balikpapan',
    category: 'Burger & Fast Food',
    rating: 4.8,
    deliveryMinutes: 25,
    deliveryFee: 8000,
    description:
        'Restoran cepat saji dengan menu burger, sandwich, kentang goreng, dan minuman segar.',
  ),
  Restaurant(
    id: 'r2',
    name: 'Pizza Corner',
    image:
        'https://images.unsplash.com/photo-1579751626657-72bc17010498?auto=format&fit=crop&w=900&q=80',
    address: 'Jl. MT Haryono No. 45, Balikpapan',
    category: 'Pizza & Pasta',
    rating: 4.7,
    deliveryMinutes: 30,
    deliveryFee: 10000,
    description:
        'Pilihan pizza hangat dengan topping lengkap, saus spesial, dan menu pasta sederhana.',
  ),
  Restaurant(
    id: 'r3',
    name: 'Crispy Chicken Lab',
    image:
        'https://images.unsplash.com/photo-1598515214211-89d3c73ae83b?auto=format&fit=crop&w=900&q=80',
    address: 'Jl. Ahmad Yani No. 8, Balikpapan',
    category: 'Chicken & Rice Bowl',
    rating: 4.6,
    deliveryMinutes: 20,
    deliveryFee: 7000,
    description:
        'Menu ayam crispy, rice bowl, dan paket hemat untuk makan siang maupun malam.',
  ),
  Restaurant(
    id: 'r4',
    name: 'Fresh Drink Station',
    image:
        'https://images.unsplash.com/photo-1621506289937-a8e4df240d0b?auto=format&fit=crop&w=900&q=80',
    address: 'Jl. Ruhui Rahayu No. 21, Balikpapan',
    category: 'Drink & Dessert',
    rating: 4.5,
    deliveryMinutes: 18,
    deliveryFee: 6000,
    description:
        'Minuman dingin, jus buah, dessert ringan, dan menu pelengkap setelah makan.',
  ),
];

Restaurant findRestaurantById(String id) {
  return restaurants.firstWhere((restaurant) => restaurant.id == id);
}
