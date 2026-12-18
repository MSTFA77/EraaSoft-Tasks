void main() {
  Map<String, double> storeProducts = {
    'Laptop': 25000,
    'Wireless Mouse': 450,
    'Mechanical Keyboard': 1850,
    'USB-C Hub': 600,
    'Headphones': 1200,
  };
  List<String> cart = ['Wireless Mouse', 'USB-C Hub', 'Headphones'];
  for (var item in cart) {
    if (storeProducts.containsKey(item)) {
      print('$item: ${storeProducts[item]} EGP');
    } else {
      print('$item: Not found in store');
    }
  }
  double total = cart.fold(
    0.0,
    (sum, item) => sum + (storeProducts[item] ?? 0.0),
  );
  print('\nTotal before discount: ${total.toStringAsFixed(2)} EGP');
  if (cart.isNotEmpty) {
    String mostExpensive = cart.reduce(
      (a, b) => (storeProducts[a] ?? 0) > (storeProducts[b] ?? 0) ? a : b,
    );
    print(
      'Most expensive in cart: $mostExpensive (${storeProducts[mostExpensive]} EGP)',
    );
  }

  double finalPrice = calculateFinalPrice(total);
  print('Final price after discount: ${finalPrice.toStringAsFixed(2)} EGP');
}

double calculateFinalPrice(double total) {
  if (total > 1000) {
    return total * 0.90;
  }
  return total;
}
