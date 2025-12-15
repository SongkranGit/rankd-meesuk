import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

typedef XFileCallback = void Function(XFile item);

class XImagePicker {
  XImagePicker._();

  static Future<void> showImagePicker(context, XFileCallback callback) async {
    showModalBottomSheet(
        context: context,
        builder: (BuildContext bc) {
          return SafeArea(
            child: Container(
              child: Wrap(
                children: <Widget>[
                  ListTile(
                      leading: Icon(Icons.photo_library),
                      title: Text('Photo Library'),
                      onTap: () async {
                        XFile? pickedFile = await _getImagePicker(ImageSource.gallery);
                        callback(pickedFile!);
                        Navigator.pop(context);
                      }),
                  ListTile(
                    leading: Icon(Icons.photo_camera),
                    title: Text('Camera'),
                    onTap: () async {
                      XFile? pickedFile = await _getImagePicker(ImageSource.camera);
                      callback(pickedFile!);
                      Navigator.pop(context);
                    },
                  ),
                ],
              ),
            ),
          );
        });
  }

  static Future<XFile?> _getImagePicker(ImageSource imageSource) async {
    try {
      final XFile? pickedFile = await ImagePicker().pickImage(
        source: imageSource,
        imageQuality: 50,
        maxHeight: 600,
        maxWidth: 800,
      );
      if (pickedFile == null) {
        Get.snackbar('Error', 'No image selected', snackPosition: SnackPosition.BOTTOM);
      }
      return pickedFile;
    } catch (e) {
      print(e);
      return null;
    }
  }
}
