class ItemModel {
  final String image;
  final String name;
  final String description;
  final double price;
  final String timer;
  final String calories;
  final String rating;
  final List<String> ingredients;
  final String reviews;
  final List<String> emoji;
  bool isFavorite;
  final String type;
  int quantity = 1;
  final String size;

  ItemModel({
    required this.size,
    required this.quantity,
    required this.type,
    required this.isFavorite,
    required this.price,
    required this.timer,
    required this.calories,
    required this.rating,
    required this.ingredients,
    required this.reviews,
    required this.emoji,
    required this.image,
    required this.name,
    required this.description,
  });
}
final List<ItemModel> itemList = [

  ItemModel(
    size: 'Large',
    quantity: 1,
    type: 'Burger Palace',
    isFavorite: false,
    image: 'assets/images/offer1.jpg',
    name: 'Special Beef Burger',
    description:
    'A succulent flame-grilled beef patty layered with melted cheddar cheese, crisp lettuce, fresh tomatoes and our signature house sauce inside a toasted sesame seed bun. Prepared daily using fresh ingredients to deliver rich flavor and perfect texture in every bite.',
    price: 12.50,
    timer: '20',
    calories: '350',
    rating: '4.8',
    reviews: '128 reviews',
    ingredients: ['Beef Patty', 'Cheddar', 'Lettuce', 'Tomato'],
    emoji: ['🥩','🧀','🥬','🍅'],
  ),

  ItemModel(
    size: 'Medium',
    quantity: 1,
    type: 'Burger Palace',
    isFavorite: true,
    image: 'assets/images/offer2.jpg',
    name: 'Chicken Burger',
    description:
    'Crispy golden fried chicken breast topped with fresh lettuce, creamy mayo and pickles inside a warm toasted bun. A perfect combination of crunch and tenderness with every bite.',
    price: 10.00,
    timer: '18',
    calories: '320',
    rating: '4.6',
    reviews: '95 reviews',
    ingredients: ['Chicken', 'Mayo', 'Lettuce'],
    emoji: ['🍗','🥫','🥬'],
  ),

  ItemModel(
    size: 'Small',
    quantity: 1,
    type: 'Pizza Palace',
    isFavorite: false,
    image: 'assets/images/offer3.jpg',
    name: 'Pepperoni Pizza',
    description:
    'Stone-baked pizza topped with rich tomato sauce, mozzarella cheese and premium pepperoni slices. Baked until perfectly melted and slightly crispy for authentic Italian flavor.',
    price: 14.00,
    timer: '25',
    calories: '500',
    rating: '4.9',
    reviews: '210 reviews',
    ingredients: ['Pepperoni', 'Mozzarella', 'Sauce'],
    emoji: ['🍕','🧀','🍅'],
  ),

  ItemModel(
    size: 'Large',
    quantity: 1,
    type: 'Pizza Palace',
    isFavorite: true,
    image: 'assets/images/offer1.jpg',
    name: 'Cheese Pizza',
    description:
    'Classic pizza covered with layers of mozzarella cheese and our homemade tomato sauce baked on fresh dough for a soft inside and crispy edges.',
    price: 13.00,
    timer: '22',
    calories: '480',
    rating: '4.7',
    reviews: '150 reviews',
    ingredients: ['Cheese', 'Sauce'],
    emoji: ['🧀','🍅'],
  ),

  ItemModel(
    size: 'Medium',
      quantity: 1,
    type: 'Chicken Palace',
    isFavorite: false,
    image: 'assets/images/offer2.jpg',
    name: 'Grilled Chicken',
    description:
    'Tender grilled chicken breast marinated in special herbs and spices then cooked to perfection for a healthy and protein-rich meal.',
    price: 11.50,
    timer: '15',
    calories: '280',
    rating: '4.5',
    reviews: '80 reviews',
    ingredients: ['Chicken', 'Spices'],
    emoji: ['🍗','🌶️'],
  ),

  ItemModel(
    size: 'Small',
    quantity: 1,
    type: 'Fries Palace',
    isFavorite: true,
    image: 'assets/images/offer3.jpg',
    name: 'French Fries',
    description:
    'Fresh potatoes cut daily and fried until golden crispy, lightly salted and served hot with our special dipping sauce.',
    price: 5.00,
    timer: '10',
    calories: '220',
    rating: '4.4',
    reviews: '60 reviews',
    ingredients: ['Potato', 'Salt'],
    emoji: ['🍟','🧂'],
  ),

  ItemModel(
    size: 'Large',
    quantity: 1,
    type: 'Burger Palace',
    isFavorite: false,
    image: 'assets/images/offer1.jpg',
    name: 'Double Burger',
    description:
    'Two juicy beef patties stacked with melted cheese, onions and sauce inside a soft toasted bun delivering a rich and satisfying flavor.',
    price: 15.50,
    timer: '20',
    calories: '600',
    rating: '4.9',
    reviews: '300 reviews',
    ingredients: ['Beef', 'Cheese', 'Onion'],
    emoji: ['🥩','🧀','🧅'],
  ),

  ItemModel(
    size: 'Medium',
    quantity: 1,
    type: 'Burger Palace',
    isFavorite: true,
    image: 'assets/images/offer2.jpg',
    name: 'Zinger Burger',
    description:
    'Spicy crunchy chicken fillet topped with fresh lettuce and zinger sauce giving a perfect balance of heat and flavor.',
    price: 11.00,
    timer: '17',
    calories: '340',
    rating: '4.6',
    reviews: '110 reviews',
    ingredients: ['Chicken', 'Sauce'],
    emoji: ['🍗','🥫'],
  ),

  ItemModel(
    size: 'Small',
    quantity: 1,
    type: 'Pizza Palace',
    isFavorite: false,
    image: 'assets/images/offer3.jpg',
    name: 'BBQ Pizza',
    description:
    'Oven-baked pizza topped with smoky barbecue chicken, onions and melted mozzarella cheese for a rich smoky taste.',
    price: 15.00,
    timer: '24',
    calories: '520',
    rating: '4.8',
    reviews: '175 reviews',
    ingredients: ['Chicken', 'BBQ sauce'],
    emoji: ['🍕','🍗'],
  ),

  ItemModel(
    size: 'Large',
    quantity: 1,
    type: 'Pizza Palace',
    isFavorite: true,
    image: 'assets/images/offer1.jpg',
    name: 'Veggie Pizza',
    description:
    'A colorful mix of fresh vegetables including tomatoes, peppers and onions on melted cheese and classic tomato sauce.',
    price: 12.00,
    timer: '23',
    calories: '410',
    rating: '4.5',
    reviews: '90 reviews',
    ingredients: ['Tomato', 'Pepper', 'Onion'],
    emoji: ['🍅','🫑','🧅'],
  ),

  ItemModel(
    size: 'Medium',
    quantity: 1,
    type: 'Chicken Palace',
    isFavorite: false,
    image: 'assets/images/offer2.jpg',
    name: 'Hot Wings',
    description:
    'Spicy chicken wings tossed in hot sauce and cooked until juicy inside and crispy outside. Perfect for spicy lovers.',
    price: 9.50,
    timer: '14',
    calories: '300',
    rating: '4.7',
    reviews: '140 reviews',
    ingredients: ['Chicken', 'Hot sauce'],
    emoji: ['🍗','🌶️'],
  ),

  ItemModel(
    size: 'Small',
    quantity: 1,
    type: 'Chicken Palace',
    isFavorite: true,
    image: 'assets/images/offer3.jpg',
    name: 'Nuggets',
    description:
    'Bite-sized chicken nuggets coated in seasoned breadcrumbs and fried until golden brown served with dipping sauce.',
    price: 8.00,
    timer: '12',
    calories: '260',
    rating: '4.6',
    reviews: '120 reviews',
    ingredients: ['Chicken'],
    emoji: ['🍗'],
  ),

  ItemModel(
    size: 'Large',
    quantity: 1,
    type: 'Cheese Palace',
    isFavorite: false,
    image: 'assets/images/offer1.jpg',
    name: 'Cheese Sandwich',
    description:
    'Toasted sandwich filled with melted cheese and buttered bread creating a simple yet delicious comfort meal.',
    price: 6.50,
    timer: '8',
    calories: '200',
    rating: '4.3',
    reviews: '70 reviews',
    ingredients: ['Bread', 'Cheese'],
    emoji: ['🍞','🧀'],
  ),

  ItemModel(
    size: 'Medium',
    quantity: 1,
    type: 'Cheese Palace',
    isFavorite: true,
    image: 'assets/images/offer2.jpg',
    name: 'Club Sandwich',
    description:
    'Triple layered sandwich packed with chicken, lettuce and sauce toasted to perfection and served warm.',
    price: 9.00,
    timer: '10',
    calories: '290',
    rating: '4.4',
    reviews: '85 reviews',
    ingredients: ['Chicken', 'Bread', 'Lettuce'],
    emoji: ['🍗','🍞','🥬'],
  ),

  ItemModel(
    size: 'Small',
    quantity: 1,
    type: 'Dessert Palace',
    isFavorite: false,
    image: 'assets/images/offer3.jpg',
    name: 'Ice Cream',
    description:
    'Creamy vanilla soft ice cream made from fresh milk and natural flavors giving a refreshing sweet taste.',
    price: 4.50,
    timer: '5',
    calories: '180',
    rating: '4.9',
    reviews: '200 reviews',
    ingredients: ['Milk', 'Sugar'],
    emoji: ['🍦','🥛'],
  ),

];
