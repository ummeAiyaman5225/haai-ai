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
  var pendingAttachmentPath = RxnString();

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
    final attachmentPath = pendingAttachmentPath.value;
    if (text.isEmpty && attachmentPath == null && !isLoading.value) return;

    if (currentChatId.value == null) {
      currentChatId.value = await DBHelper.createChat();
    }

    // Add placeholder message to UI immediately
    var userMessage = MessageModel(
      text: text,
      sender: 'user',
      timestamp: DateTime.now(),
      attachmentPath: attachmentPath,
    );

    messages.add(userMessage);
    messageController.clear();
    pendingAttachmentPath.value = null; // Clear after send
    _scrollToBottom();

    if (messages.length == 1) {
      _updateTitle(text.isNotEmpty ? text : "Image Message");
    }

    isLoading.value = true;
    _scrollToBottom();
    
    String? fileId;
    if (attachmentPath != null) {
      fileId = await _aiProvider.uploadFile(attachmentPath);
      if (fileId == null) {
        isLoading.value = false;
        Get.snackbar("Upload Failed", "File upload failed");
        return;
      }
      // Update message with fileId before saving to DB
      final index = messages.indexOf(userMessage);
      userMessage = MessageModel(
        text: text,
        sender: 'user',
        timestamp: userMessage.timestamp,
        attachmentPath: attachmentPath,
        fileId: fileId,
      );
      if (index != -1) {
        messages[index] = userMessage;
      }
    }

    await DBHelper.insertMessage(currentChatId.value!, userMessage);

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
        FilePickerResult? result = await FilePicker.pickFiles();
        if (result != null && result.files.single.path != null) {
          pendingAttachmentPath.value = result.files.single.path;
        }
      } catch (e) {
        debugPrint("File picking error: $e");
        Get.snackbar("Error", "Could not pick file: $e", snackPosition: SnackPosition.BOTTOM);
      }
      return;
    }

    if (file != null) {
      pendingAttachmentPath.value = file.path;
    }
  }

  void removeAttachment() {
    pendingAttachmentPath.value = null;
  }

  void startNewChat() {
    currentChatId.value = null;
    messages.clear();
    chatTitle.value = "New Chat";
    pendingAttachmentPath.value = null;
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
