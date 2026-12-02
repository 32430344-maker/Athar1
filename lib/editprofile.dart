import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'store.dart';
import 'style.dart';

class EditProfile extends StatefulWidget {
  const EditProfile({required this.store, required this.updateStore, super.key});
  // a copy of the store, we change its fields while the user is typing
  final Store store;
  // callback function to return the new store to the home page
  final Function(Store) updateStore;

  @override
  State<EditProfile> createState() => _EditProfileState();
}
class _EditProfileState extends State<EditProfile> {
  String _error = ''; // message displayed when a field is empty

  // opens the device gallery so the user can choose a logo photo
  void uploadPhoto() async {
    XFile? photo = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (photo != null) { // photo is null if the user closed the gallery without choosing
      setState(() {
        widget.store.logoPath = photo.path;
      });
    }
  }
  void save() {
    if (widget.store.name == '' || widget.store.phone == '' || widget.store.email == '') {
      setState(() {
        _error = 'Name, phone and email can\'t be empty';
      });
      return;
    }
    widget.updateStore(widget.store);
    Navigator.of(context).pop();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit profile'),
      ),
      body: ListView(padding: const EdgeInsets.all(20), children: [
        // the logo: the user taps on it to upload a new photo
        Center(
          child: GestureDetector(
            onTap: () { uploadPhoto(); },
            child: Stack(children: [
              ClipOval(
                child: Container(
                  width: 110,
                  height: 110,
                  color: Colors.white,
                  child: widget.store.logoPath == null
                      ? const Icon(Icons.storefront_outlined, size: 50, color: greyText)
                      : showPhoto(widget.store.logoPath!),
                ),
              ),
              // small camera circle on the corner of the logo
              Positioned(
                right: 0,
                bottom: 0,
                child: Container(
                  padding: const EdgeInsets.all(7),
                  decoration: const BoxDecoration(color: mainColor, shape: BoxShape.circle),
                  child: const Icon(Icons.camera_alt_outlined, size: 18, color: Colors.white),
                ),
              ),
            ]),
          ),
        ),
        const SizedBox(height: 8),
        const Center(child: Text('Tap to upload photo', style: TextStyle(color: greyText))),
        const SizedBox(height: 24),
        TextField(
          decoration: inputStyle(widget.store.name, Icons.storefront_outlined),
          onChanged: (text) { widget.store.name = text; },
        ),
        const SizedBox(height: 12),
        TextField(
          decoration: inputStyle(widget.store.phone, Icons.phone_outlined),
          keyboardType: TextInputType.phone,
          onChanged: (text) { widget.store.phone = text; },
        ),
        const SizedBox(height: 12),
        TextField(
          decoration: inputStyle(widget.store.email, Icons.mail_outline),
          keyboardType: TextInputType.emailAddress,
          onChanged: (text) { widget.store.email = text; },
        ),
        const SizedBox(height: 12),
        TextField(
          decoration: inputStyle(widget.store.description, Icons.notes),
          maxLines: 3,
          onChanged: (text) { widget.store.description = text; },
        ),
        const SizedBox(height: 24),
        ElevatedButton(style: blackButton, onPressed: () { save(); }, child: const Text('Save')),
        const SizedBox(height: 12),
        Center(child: Text(_error, style: const TextStyle(color: Colors.red))),
      ]),
    );
  }
}