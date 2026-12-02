import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'store.dart';
import 'style.dart';

class AddProduct extends StatefulWidget {
  const AddProduct({required this.addProduct, super.key});
  // callback function to return the new product to the home page
  final Function(Product) addProduct;

  @override
  State<AddProduct> createState() => _AddProductState();
}
class _AddProductState extends State<AddProduct> {
  String? _photoPath; // null until the user uploads a photo
  String _description = '';
  String _price = '';
  String _error = ''; // message displayed when the input is wrong

  // opens the device gallery so the user can choose the product photo
  void uploadPhoto() async {
    XFile? photo = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (photo != null) { // photo is null if the user closed the gallery without choosing
      setState(() {
        _photoPath = photo.path;
      });
    }
  }
  void add() {
    double? price = double.tryParse(_price); // null if the user didn't enter a number
    if (_photoPath == null || _description == '' || price == null) {
      setState(() {
        _error = 'Upload a photo and enter a description and a valid price';
      });
      return;
    }
    widget.addProduct(Product(_description, price, _photoPath!));
    Navigator.of(context).pop();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add product'),
      ),
      body: ListView(padding: const EdgeInsets.all(20), children: [
        // the photo box: the user taps on it to upload a photo
        GestureDetector(
          onTap: () { uploadPhoto(); },
          child: Container(
            height: 240,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: borderColor, width: 1.5),
            ),
            child: _photoPath == null
                ? const Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                    Icon(Icons.add_a_photo_outlined, size: 44, color: mainColor),
                    SizedBox(height: 8),
                    Text('Add photo', style: TextStyle(fontSize: 16)),
                    SizedBox(height: 2),
                    Text('Tap to upload from your device', style: TextStyle(color: greyText, fontSize: 13)),
                  ])
                : ClipRRect(
                    borderRadius: BorderRadius.circular(15),
                    child: showPhoto(_photoPath!),
                  ),
          ),
        ),
        const SizedBox(height: 20),
        TextField(
          decoration: inputStyle('Description', Icons.notes),
          maxLines: 3,
          onChanged: (text) { _description = text; },
        ),
        const SizedBox(height: 12),
        TextField(
          decoration: inputStyle('Price', Icons.attach_money),
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          onChanged: (text) { _price = text; },
        ),
        const SizedBox(height: 24),
        ElevatedButton(style: blackButton, onPressed: () { add(); }, child: const Text('Add product')),
        const SizedBox(height: 12),
        Center(child: Text(_error, textAlign: TextAlign.center, style: const TextStyle(color: Colors.red))),
      ]),
    );
  }
}