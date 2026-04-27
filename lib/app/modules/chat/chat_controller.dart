import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import '../../data/local/db_helper.dart';
import '../../data/providers/ai_provider.dart';
import '../../models/message_model.dart';

class ChatController extends GetxController {
  final AIProvider _aiProvider = AIProvider();
  final ImagePicker _picker = ImagePicker();
  
  final messageController = TextEditingController();
  final scrollController = ScrollController();
  
  var messages = <MessageModel>[].obs;
  var isLoading = false.obs;
  var currentChatId = RxnInt();
  var chatTitle = "New Chat".obs;

  void _updateTitle(String firstMessage) {
    if (firstMessage.length > 20) {
      chatTitle.value = "${firstMessage.substring(0, 20)}...";
    } else {
      chatTitle.value = firstMessage;
    }
  }

  void loadChat(int chatId, List<MessageModel> history) {
    currentChatId.value = chatId;
    messages.assignAll(history);
    if (history.isNotEmpty) {
      _updateTitle(history.first.text);
    } else {
      chatTitle.value = "New Chat";
    }
    _scrollToBottom();
  }

  Future<void> sendMessage() async {
    final text = messageController.text.trim();
    if (text.isEmpty && !isLoading.value) return;

    if (currentChatId.value == null) {
      currentChatId.value = await DBHelper.createChat();
    }

    final userMessage = MessageModel(
      text: text,
      sender: 'user',
      timestamp: DateTime.now(),
    );

    messages.add(userMessage);
    messageController.clear();
    _scrollToBottom();

    if (messages.length == 1) {
      _updateTitle(text);
    }

    await DBHelper.insertMessage(currentChatId.value!, userMessage);

    isLoading.value = true;
    _scrollToBottom();
    
    try {
      final aiResponse = await _aiProvider.getAIResponse(messages);
      
      final aiMessage = MessageModel(
        text: aiResponse,
        sender: 'ai',
        timestamp: DateTime.now(),
      );

      messages.add(aiMessage);
      await DBHelper.insertMessage(currentChatId.value!, aiMessage);
    } finally {
      isLoading.value = false;
      _scrollToBottom();
    }
  }

  Future<void> pickAttachment(String type) async {
    XFile? file;
    if (type == 'camera') {
      file = await _picker.pickImage(source: ImageSource.camera);
    } else if (type == 'gallery') {
      file = await _picker.pickImage(source: ImageSource.gallery);
    } else if (type == 'files') {
      try {
        // file_picker v11: FilePicker.pickFiles() is a static method
        FilePickerResult? result = await FilePicker.pickFiles();
        if (result != null && result.files.single.path != null) {
          _sendAttachment(result.files.single.path!);
        }
      } catch (e) {
        debugPrint("File picking error: $e");
        Get.snackbar("Error", "Could not pick file: $e", snackPosition: SnackPosition.BOTTOM);
      }
      return;
    }

    if (file != null) {
      _sendAttachment(file.path);
    }
  }

  void _sendAttachment(String path) async {
    if (currentChatId.value == null) {
      currentChatId.value = await DBHelper.createChat();
    }

    final message = MessageModel(
      text: "Attached file: ${path.split('/').last}",
      sender: 'user',
      timestamp: DateTime.now(),
      attachmentPath: path,
    );

    messages.add(message);
    await DBHelper.insertMessage(currentChatId.value!, message);
    _scrollToBottom();
    
    _getAIPlaceholderResponse();
  }

  void _getAIPlaceholderResponse() async {
    isLoading.value = true;
    await Future.delayed(const Duration(seconds: 1));
    final aiMessage = MessageModel(
      text: "I received your attachment. How can I help you with it?",
      sender: 'ai',
      timestamp: DateTime.now(),
    );
    messages.add(aiMessage);
    if (currentChatId.value != null) {
      await DBHelper.insertMessage(currentChatId.value!, aiMessage);
    }
    isLoading.value = false;
    _scrollToBottom();
  }

  void startNewChat() {
    currentChatId.value = null;
    messages.clear();
    chatTitle.value = "New Chat";
  }

  void _scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 100), () {
      if (scrollController.hasClients) {
        scrollController.animateTo(
          scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  void onClose() {
    messageController.dispose();
    scrollController.dispose();
    super.onClose();
  }
}
