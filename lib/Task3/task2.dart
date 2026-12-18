void main() {
  Map products = {
    'iphone 18 Pro': 90000,
    'iphone 17': 60000,
    'iphone 17 Pro Max': 70000,
    'iphone Duo': 150000,
    'iphone 16 Pro Max': 55237,
  };
  // Print all products and prices.
  products.forEach((name, value) {
    print('The product is : $name\nPrice is : $value EGP');
  });

  // Find the most expensive product.
  var mostExpensive = products.entries.reduce(
    (a, b) => a.value > b.value ? a : b,
  );
  print(
    "The most expensive Product is : ${mostExpensive.key} = ${mostExpensive.value} EGP",
  );

  var cheapest = products.entries.reduce((a, b) => a.value < b.value ? a : b);
  print("The Cheapest Product is : ${cheapest.key} = ${cheapest.value} EGP");

  double total = products.values.fold(0.0, (sum, price) => sum + price);
  print("The total price of all products is : $total EGP");

  String result = products.entries.fold('', (text, entry) {
    if (entry.value > 60000) {
      return '$text${entry.key}: ${entry.value} EGP\n';
    }
    return text;
  });
  print("products with prices greater than 60000 EGP :\n $result");
}
