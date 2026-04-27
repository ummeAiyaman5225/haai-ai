import 'package:get/get.dart';
import '../../data/local/db_helper.dart';
import '../chat/chat_controller.dart';

class HistoryController extends GetxController {
  var chats = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadChats();
  }

  void loadChats() async {
    chats.assignAll(await DBHelper.getChats());
  }

  void selectChat(int chatId) async {
    final messages = await DBHelper.getMessages(chatId);
    Get.find<ChatController>().loadChat(chatId, messages);
    Get.back();
  }

  void deleteChat(int chatId) async {
    await DBHelper.deleteChat(chatId);
    loadChats();
  }
}
