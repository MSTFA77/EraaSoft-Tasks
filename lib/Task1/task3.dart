class Products{
Map products = {
    'cheese': {
      "Rate": 4.5,
      "Quantity": 1,
      "Price": '${40.52} EGP Per Unit',
      "Available": true,
    },
    'milk': {
      "Rate": 4.8,
      "Quantity": 5,
      "Price": '${35.99} EGP Per Unit',
      "Available": true,
    },
    'bread': {
      "Rate": 4.2,
      "Quantity": 6,
      "Price": '${15.78} EGP Per Unit',
      "Available": true,
    },
    'eggs': {
      "Rate": 4.7,
      "Quantity": 0,
      "Price": '${150.05} EGP Per Unit',
      "Available": false,
    },
    'butter': {
      "Rate": 4.6,
      "Quantity": 7,
      "Price": '${95} EGP Per Unit',
      "Available": true,
    },
    'juice': {
      "Rate": 4.0,
      "Quantity": 0,
      "Price": '${25} EGP Per Unit',
      "Available": false,
    },
  };
}

class ShoppingReceipt {
  
  double calculateTotal(Map products) {
    return products.values.where((item) => item['Available'] == true).fold(
      0.0,
      (sum, item) {
        double price = double.parse(item['Price'].toString().split(' ')[0]);
        return sum + price;
      },
    );
  }

 
}


class ViewTotal {
  void printTotal() {
    final products = Products().products;
    final total = ShoppingReceipt().calculateTotal(products);

    final buffer = StringBuffer();

    buffer.writeln('');
    buffer.writeln('==============================================');
    buffer.writeln('               MY STORE');
    buffer.writeln('             SHOPPING RECEIPT');
    buffer.writeln('==============================================');
    buffer.writeln(
      '${'PRODUCT'.padRight(13)}'
      '${'QTY'.padRight(6)}'
      '${'RATE'.padRight(8)}'
      'PRICE',
    );
    buffer.writeln('----------------------------------------------');

    products.forEach((name, details) {
      if (details['Available'] == true) {
        final price = details['Price'].toString().split(' ')[0];

        buffer.writeln(
          '${name.padRight(13)}'
          '${details['Quantity'].toString().padRight(6)}'
          '${details['Rate'].toString().padRight(8)}'
          '$price EGP',
        );
      }
    });

    buffer.writeln('----------------------------------------------');
    buffer.writeln(
      '${'TOTAL'.padRight(27)}'
      '${total.toStringAsFixed(2)} EGP',
    );
    buffer.writeln('==============================================');
    buffer.writeln('          THANK YOU FOR SHOPPING!');
    buffer.writeln('==============================================');

    print(buffer);
  }
}


void main(){
        ViewTotal view = ViewTotal();
        view.printTotal();
}


