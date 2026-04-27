import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'chat_controller.dart';
import '../../theme/app_colors.dart';
import '../../routes/app_pages.dart';
import '../../models/message_model.dart';

class ChatView extends GetView<ChatController> {
  const ChatView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(
                'assets/haai_logo.png',
                width: 32,
                height: 32,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Obx(() => Text(
                controller.chatTitle.value,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 18),
              )),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const FaIcon(FontAwesomeIcons.clockRotateLeft, size: 20),
            onPressed: () => Get.toNamed(Routes.HISTORY),
          ),
          IconButton(
            icon: const FaIcon(FontAwesomeIcons.plus, size: 20),
            onPressed: () => controller.startNewChat(),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: Obx(() => controller.messages.isEmpty
                ? _buildEmptyState()
                : ListView.builder(
                    controller: controller.scrollController,
                    padding: const EdgeInsets.all(16),
                  itemCount: controller.isLoading.value && 
                               controller.messages.isNotEmpty && 
                               controller.messages.last.sender == 'user'
                        ? controller.messages.length + 1 
                        : controller.messages.length,
                    itemBuilder: (context, index) {
                      if (index == controller.messages.length) {
                        return _buildMessageBubble(MessageModel(
                          text: "...",
                          sender: 'ai',
                          timestamp: DateTime.now(),
                        ), isThinking: true);
                      }
                      final message = controller.messages[index];
                      return _buildMessageBubble(message);
                    },
                  )),
          ),

          _buildInputArea(),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withOpacity(0.2),
                  blurRadius: 30,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.asset(
                'assets/haai_logo.png',
                fit: BoxFit.cover,
              ),
            ),
          ).animate().scale(duration: 600.ms).fadeIn(),
          const SizedBox(height: 16),
          Text(
            "How can I help you today?",
            style: TextStyle(
              fontSize: 20,
              color: AppColors.textSecondary.withOpacity(0.8),
              fontWeight: FontWeight.w500,
            ),
          ).animate().fadeIn(delay: 300.ms),
        ],
      ),
    );
  }

  Widget _buildMessageBubble(MessageModel message, {bool isThinking = false}) {
    bool isUser = message.sender == 'user';
    
    if (!isUser) {
      return Padding(
        padding: const EdgeInsets.only(bottom: 24, left: 16, right: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                Obx(() {
                  final loading = controller.isLoading.value;
                  final isLatest = controller.messages.isNotEmpty && controller.messages.last == message;
                  
                  if (isThinking || (isLatest && loading)) {
                    return const SizedBox(
                      width: 42,
                      height: 42,
                      child: CircularProgressIndicator(
                        strokeWidth: 1.5,
                        valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
                      ),
                    );
                  }
                  return const SizedBox(width: 42, height: 42);
                }),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(
                    'assets/haai_logo.png',
                    width: 28,
                    height: 28,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.surface.withOpacity(0.3),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppColors.glassBorder.withOpacity(0.1)),
              ),
              child: isThinking
                ? const Text(
                    "...",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: AppColors.secondary,
                    ),
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (message.attachmentPath != null)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(16),
                            child: Image.file(
                              File(message.attachmentPath!),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      Text(
                        message.text,
                        style: const TextStyle(
                          fontSize: 17,
                          height: 1.6,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ],
                  ),
            ),
          ],
        ),
      ).animate().fadeIn(duration: 400.ms).slideY(begin: 0.1, end: 0);
    }

    // User message remains in a bubble
    return Padding(
      padding: const EdgeInsets.only(bottom: 16, left: 60, right: 16),
      child: Align(
        alignment: Alignment.centerRight,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          decoration: BoxDecoration(
            color: AppColors.userBubble,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
              bottomLeft: Radius.circular(20),
              bottomRight: Radius.circular(4),
            ),
            border: Border.all(color: AppColors.primary.withOpacity(0.1)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              if (message.attachmentPath != null)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.file(File(message.attachmentPath!)),
                  ),
                ),
              Text(
                message.text,
                style: const TextStyle(fontSize: 16, height: 1.4),
              ),
            ],
          ),
        ),
      ),
    ).animate().fadeIn(duration: 300.ms).slideX(begin: 0.1, end: 0);
  }

  Widget _buildInputArea() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      decoration: BoxDecoration(
        color: AppColors.background,
        border: Border(top: BorderSide(color: AppColors.glassBorder)),
      ),
      child: SafeArea(
        child: Row(
          children: [
            IconButton(
              icon: const FaIcon(FontAwesomeIcons.paperclip, size: 20),
              onPressed: () => _showAttachmentOptions(),
              color: AppColors.textSecondary,
            ),
            Expanded(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: AppColors.glassBorder),
                ),
                child: TextField(
                  controller: controller.messageController,
                  decoration: const InputDecoration(
                    hintText: "Ask anything...",
                    border: InputBorder.none,
                    hintStyle: TextStyle(color: AppColors.textSecondary),
                  ),
                  onSubmitted: (_) => controller.sendMessage(),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Obx(() => GestureDetector(
              onTap: () => controller.isLoading.value ? null : controller.sendMessage(),
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: controller.isLoading.value 
                    ? null 
                    : AppColors.premiumGradient,
                  color: controller.isLoading.value ? Colors.red.withOpacity(0.2) : null,
                ),
                child: FaIcon(
                  controller.isLoading.value ? FontAwesomeIcons.stop : FontAwesomeIcons.paperPlane, 
                  size: 18, 
                  color: controller.isLoading.value ? Colors.redAccent : Colors.white,
                ),
              ),
            )),
          ],
        ),
      ),
    );
  }

  void _showAttachmentOptions() {
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.all(24),
        decoration: const BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(24),
            topRight: Radius.circular(24),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              "Add Attachment",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildOption(FontAwesomeIcons.camera as IconData, "Camera", () {
                  Get.back();
                  controller.pickAttachment('camera');
                }),
                _buildOption(FontAwesomeIcons.image as IconData, "Gallery", () {
                  Get.back();
                  controller.pickAttachment('gallery');
                }),
                _buildOption(FontAwesomeIcons.fileLines as IconData, "File", () {
                  Get.back();
                  controller.pickAttachment('files');
                }),
              ],
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Widget _buildOption(IconData icon, String label, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.glassBorder),
            ),
            child: FaIcon(icon as FaIconData?, color: AppColors.primary),
          ),
          const SizedBox(height: 8),
          Text(label, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }
}
