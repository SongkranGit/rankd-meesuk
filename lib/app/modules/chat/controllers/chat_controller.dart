import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class ChatController extends GetxController {
  // late FirebaseDatabase database;
  // late DatabaseReference dbChatRef;
  Rx<String> chatFullName = ''.obs;
  late TextEditingController inputChatController;

  @override
  void onInit() {
    super.onInit();
    // database = FirebaseDatabase.instance;
    // DatabaseReference mRootRef = FirebaseDatabase.instance.ref();
    inputChatController = TextEditingController();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {}
}
