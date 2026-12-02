class Store {
  String name;
  String description;
  String phone;
  String email;
  String? logoPath; // path of the logo photo on the device, null if no photo yet

  Store(this.name, this.description, this.phone, this.email, this.logoPath);
}

class Product {
  String description;
  double price;
  String photoPath; // path of the product photo on the device

  Product(this.description, this.price, this.photoPath);
}

// list of products added by the user. It starts empty
List<Product> products = [];


