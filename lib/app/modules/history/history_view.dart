import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'history_controller.dart';
import '../../theme/app_colors.dart';

class HistoryView extends GetView<HistoryController> {
  const HistoryView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Chat History")),
      body: Obx(() => controller.chats.isEmpty
          ? _buildEmptyState()
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: controller.chats.length,
              itemBuilder: (context, index) {
                final chat = controller.chats[index];
                return _buildHistoryItem(chat);
              },
            )),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          FaIcon(FontAwesomeIcons.boxOpen, size: 48, color: AppColors.textSecondary.withOpacity(0.5)),
          const SizedBox(height: 16),
          const Text("No chat history yet"),
        ],
      ),
    );
  }

  Widget _buildHistoryItem(Map<String, dynamic> chat) {
    final date = DateTime.parse(chat['created_at']);
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.glassBorder),
      ),
      child: ListTile(
        leading: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withOpacity(0.1),
                blurRadius: 8,
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.asset('assets/haai_logo.png'),
          ),
        ),
        title: Text("Chat #${chat['id']}"),
        subtitle: Text(DateFormat('MMM dd, yyyy - hh:mm a').format(date)),
        trailing: IconButton(
          icon: const FaIcon(FontAwesomeIcons.trashCan, size: 16, color: Colors.redAccent),
          onPressed: () => controller.deleteChat(chat['id']),
        ),
        onTap: () => controller.selectChat(chat['id']),
      ),
    );
  }
}
