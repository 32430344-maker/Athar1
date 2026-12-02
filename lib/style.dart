import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

// colors and styles used in all the pages
const Color mainColor = Color(0xFF1C1C1C); // almost black
const Color backgroundColor = Color(0xFFF7F7F7);
const Color borderColor = Color(0xFFE3E3E3);
const Color greyText = Color(0xFF777777);

// style of all the TextFields
InputDecoration inputStyle(String hint, IconData icon) {
  return InputDecoration(
    hintText: hint,
    hintStyle: const TextStyle(color: greyText),
    prefixIcon: Icon(icon, size: 20, color: greyText),
    filled: true,
    fillColor: Colors.white,
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: borderColor),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: mainColor, width: 1.5),
    ),
  );
}

// black button used for Save and Add
ButtonStyle blackButton = ElevatedButton.styleFrom(
  backgroundColor: mainColor,
  foregroundColor: Colors.white,
  elevation: 0,
  minimumSize: const Size(double.infinity, 52),
  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
  textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
);

// white button with a border used for Edit profile
ButtonStyle whiteButton = OutlinedButton.styleFrom(
  foregroundColor: mainColor,
  minimumSize: const Size(double.infinity, 46),
  side: const BorderSide(color: mainColor),
  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
  textStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
);

// shows a photo uploaded from the device
// on the web (Chrome) the photo path is a link so we use Image.network
// on the phone the photo path is a file so we use Image.file
Widget showPhoto(String path) {
  if (kIsWeb) {
    return Image.network(path, width: double.infinity, height: double.infinity, fit: BoxFit.cover);
  }
  return Image.file(File(path), width: double.infinity, height: double.infinity, fit: BoxFit.cover);
}