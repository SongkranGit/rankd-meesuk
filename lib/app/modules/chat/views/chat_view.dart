import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:rankdmeesuk/app/config/theme_config.dart';
import 'package:rankdmeesuk/app/shared/widgets/text/x_text_form_field.dart';

import '../controllers/chat_controller.dart';

class ChatView extends GetView<ChatController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 1,
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
        title: Text('แชท',
            style: TextStyle(
                fontSize: 18.sp, fontFamily: ThemeConfig.PROMPT_REGULAR, color: ThemeConfig.primaryTextColor)),
        centerTitle: true,
        actions: [
          GestureDetector(
            onTap: () {
              Get.back();
            },
            child: Padding(padding: const EdgeInsets.only(right: 10), child: Icon(Icons.close, size: 30.w)),
          ),
        ],
      ),
      body: Obx(
        () => Column(
          children: [
            buildMessageList(),
            buildSendMessage(),
          ],
        ),
      ),
    );
  }

  Widget buildMessageList() {
    return Expanded(
        child: Container(
      decoration: BoxDecoration(color: Colors.grey[200]),
      // child: FirebaseAnimatedList(
      //   query: controller.dbChatRef,
      //   reverse: false,
      //   itemBuilder: (context, snapshot, animation, index) {
      //     ChatMessage message = ChatMessage.fromJson(snapshot.value);
      //     String? imageUrl = "";
      //     //     ? controller.heroProfile.value?.imageUrl
      //     //     : controller.selectedHeroOfferTransaction.value!.avatar;
      //     return SizeTransition(
      //         key: UniqueKey(),
      //         sizeFactor: animation,
      //         child: Padding(
      //           padding: const EdgeInsets.all(8.0),
      //           child: Column(
      //             mainAxisAlignment: MainAxisAlignment.center,
      //             crossAxisAlignment: CrossAxisAlignment.start,
      //             children: [
      //               Row(
      //                 mainAxisAlignment: message.name?.toLowerCase() == controller.chatFullName.toLowerCase()
      //                     ? MainAxisAlignment.end
      //                     : MainAxisAlignment.start,
      //                 children: [
      //                   Container(
      //                     child: Column(
      //                       crossAxisAlignment: message.name?.toLowerCase() == controller.chatFullName.toLowerCase()
      //                           ? CrossAxisAlignment.end
      //                           : CrossAxisAlignment.start,
      //                       children: [
      //                         Row(
      //                           children: [
      //                             Padding(
      //                                 padding: const EdgeInsets.all(5),
      //                                 child: ClipRRect(
      //                                   borderRadius: BorderRadius.circular(20),
      //                                   child: imageUrl != null && imageUrl.isNotEmpty
      //                                       ? Image.network(
      //                                           imageUrl,
      //                                           height: 20.h,
      //                                           width: 20.h,
      //                                           fit: BoxFit.cover,
      //                                         )
      //                                       : Icon(
      //                                           FontAwesomeIcons.user,
      //                                           color: Colors.white,
      //                                           size: 20,
      //                                         ),
      //                                 )),
      //                             Text(
      //                               '${message.name}',
      //                               style: TextStyle(fontSize: 12.sp),
      //                             ),
      //                           ],
      //                         ),
      //                         Card(
      //                             elevation: 3,
      //                             child: Padding(
      //                               padding: const EdgeInsets.all(8.0),
      //                               child: Text(
      //                                 '${message.text}',
      //                                 style: TextStyle(fontSize: 12.sp),
      //                               ),
      //                             )),
      //                       ],
      //                     ),
      //                   )
      //                 ],
      //               ),
      //             ],
      //           ),
      //         ));
      //   },
      // ),
    ));
  }

  Widget buildSendMessage() {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(color: ThemeConfig.primaryColor),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(left: 10),
              child: XTextFormField(
                controller: controller.inputChatController,
                inputType: XInputType.Default,
                hintText: 'พิมพ์ข้อความ',
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(10),
            child: Center(
              child: ElevatedButton(
                child: Text(
                  'ยืนยัน',
                  style: TextStyle(fontSize: 14.sp, color: ThemeConfig.primaryColor),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                ),
                onPressed: () async {},
              ),
            ),
          ),
        ],
      ),
    );
  }
}
