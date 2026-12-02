import 'package:flutter/material.dart';
import 'store.dart';
import 'style.dart';
import 'editprofile.dart';
import 'addproduct.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}
class _HomeState extends State<Home> {
  // the store information displayed at the top of the page
  Store store = Store(
    'Athar Thrift',
    'Second-hand clothes for women, men and kids.',
    '+961 71 234 567',
    'atharthrift@gmail.com',
    null, // no logo photo at the start
  );
//called from the Edit profile page when the user presses Save
  void updateStore(Store newStore) {
    setState(() {
      store = newStore;
    });
  }
  // called from the Add product page when the user presses Add
  void addProduct(Product product) {
    setState(() {
      products.add(product);
    });
  }
  // a row with a small icon and a text, used for phone and email
  Widget infoRow(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.only(top: 6),
      child: Row(children: [
        Icon(icon, size: 16, color: greyText),
        const SizedBox(width: 6),
        Expanded(child: Text(text, style: const TextStyle(fontSize: 14))),
      ]),
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(store.name),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: mainColor,
        foregroundColor: Colors.white,
        shape: const CircleBorder(),
        onPressed: () {
          Navigator.of(context).push(MaterialPageRoute(builder: (context) => AddProduct(
            addProduct: addProduct,
          )));
        },
        child: const Icon(Icons.add, size: 30),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          // first part: the profile card
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: borderColor),
            ),
            child: Column(children: [
              Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(store.name, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
                    infoRow(Icons.phone_outlined, store.phone),
                    infoRow(Icons.mail_outline, store.email),
                    const SizedBox(height: 8),
                    Text(store.description, style: const TextStyle(fontSize: 13, color: greyText)),
                  ]),
                ),
                const SizedBox(width: 12),
                // the logo in a circle: an icon if there is no photo yet
                ClipOval(
                  child: Container(
                    width: 84,
                    height: 84,
                    color: backgroundColor,
                    child: store.logoPath == null
                        ? const Icon(Icons.storefront_outlined, size: 40, color: greyText)
                        : showPhoto(store.logoPath!),
                  ),
                ),
              ]),
              const SizedBox(height: 14),
              OutlinedButton.icon(
                style: whiteButton,
                onPressed: () {
                  // we send a copy of the store, so changes are only kept if the user presses Save
                  Navigator.of(context).push(MaterialPageRoute(builder: (context) => EditProfile(
                    store: Store(store.name, store.description, store.phone, store.email, store.logoPath),
                    updateStore: updateStore,
                  )));
                },
                icon: const Icon(Icons.edit_outlined, size: 18),
                label: const Text('Edit profile'),
              ),
            ]),
          ),
          const SizedBox(height: 20),
          // second part: the products
          Row(children: [
            const Text('Products', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
            const Spacer(),
            Text('${products.length} items', style: const TextStyle(color: greyText)),
          ]),
          const SizedBox(height: 10),
          Expanded(
            child: products.isEmpty
                ? const Center(
                    child: Column(mainAxisSize: MainAxisSize.min, children: [
                      Icon(Icons.inventory_2_outlined, size: 48, color: borderColor),
                      SizedBox(height: 8),
                      Text('No products yet', style: TextStyle(color: greyText)),
                    ]),
                  )
                : GridView.builder(
                    padding: const EdgeInsets.only(bottom: 80), // space for the + button
                    itemCount: products.length,
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 0.75,
                    ),
                    itemBuilder: (context, index) {
                      return Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: borderColor),
                        ),
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Expanded(
                            child: ClipRRect(
                              borderRadius: const BorderRadius.vertical(top: Radius.circular(14)),
                              child: showPhoto(products[index].photoPath),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(10),
                            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                              Text(products[index].description,
                                  maxLines: 1, overflow: TextOverflow.ellipsis),
                              const SizedBox(height: 4),
                              Text('\$${products[index].price.toStringAsFixed(2)}',
                                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
]),
),
]),
);
},
),
),
]),
),
);
}
}