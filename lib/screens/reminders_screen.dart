import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../services/firestore_service.dart';

class RemindersScreen extends StatefulWidget {
  const RemindersScreen({super.key});

  @override
  State<RemindersScreen> createState() => _RemindersScreenState();
}

class _RemindersScreenState extends State<RemindersScreen> {
  String? get _uid => FirebaseAuth.instance.currentUser?.uid;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Reminders'),
        backgroundColor: const Color(0xFF27AE60),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF27AE60),
        onPressed: _showAddReminderSheet,
        child: const Icon(Icons.add, color: Colors.white),
      ),
      body: _uid == null
          ? const Center(child: Text('Please log in to manage reminders.'))
          : StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
              stream: FirestoreService.instance.remindersStream(_uid!),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                final docs = snapshot.data?.docs ?? [];
                if (docs.isEmpty) {
                  return const Center(
                      child: Text('No reminders yet. Tap + to add.'));
                }
                return ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: docs.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final doc = docs[index];
                    final data = doc.data();
                    final String title =
                        (data['title'] ?? 'Untitled').toString();
                    final String category =
                        (data['category'] ?? 'Other').toString();
                    final int timeMinutes = (data['timeMinutes'] ?? 0) as int;

                    // ✅ FIXED: Convert minutes to TimeOfDay
                    final TimeOfDay time = _timeOfDayFromMinutes(timeMinutes);

                    return Dismissible(
                      key: ValueKey(doc.id),
                      background: Container(
                        decoration: BoxDecoration(
                          color: Colors.red.shade400,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        alignment: Alignment.centerRight,
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: const Icon(Icons.delete, color: Colors.white),
                      ),
                      direction: DismissDirection.endToStart,
                      onDismissed: (_) async {
                        await FirestoreService.instance
                            .deleteReminder(uid: _uid!, id: doc.id);
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.06),
                              blurRadius: 12,
                              offset: const Offset(0, 6),
                            ),
                          ],
                        ),
                        child: ListTile(
                          leading: Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: _categoryColor(category).withOpacity(0.1),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(
                              _categoryIcon(category),
                              color: _categoryColor(category),
                            ),
                          ),
                          title: Text(title,
                              style:
                                  const TextStyle(fontWeight: FontWeight.w600)),
                          subtitle: Text('$category • ${time.format(context)}'),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.delete_outline,
                                    color: Colors.red),
                                onPressed: () async {
                                  await FirestoreService.instance
                                      .deleteReminder(
                                          uid: _uid!, id: doc.id);
                                },
                                tooltip: 'Delete',
                              ),
                              const Icon(Icons.chevron_right),
                            ],
                          ),
                          onTap: () => _editReminder(
                              doc.id, title, category, time),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
      backgroundColor: const Color(0xFFF8F9FA),
    );
  }

  void _showAddReminderSheet() {
    _openReminderSheet();
  }

  void _editReminder(
      String id, String title, String category, TimeOfDay time) {
    _openReminderSheet(
        existingId: id,
        existingTitle: title,
        existingCategory: category,
        existingTime: time);
  }

  void _openReminderSheet({
    String? existingId,
    String? existingTitle,
    String? existingCategory,
    TimeOfDay? existingTime,
  }) {
    final TextEditingController titleController =
        TextEditingController(text: existingTitle ?? '');
    String category = existingCategory ?? 'Medication';
    TimeOfDay time = existingTime ?? TimeOfDay.now();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
            left: 16,
            right: 16,
            top: 20,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    existingId == null ? 'Add Reminder' : 'Edit Reminder',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              TextField(
                controller: titleController,
                decoration: const InputDecoration(
                  labelText: 'Title',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(12)),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                value: category,
                items: const [
                  DropdownMenuItem(
                      value: 'Medication', child: Text('Medication')),
                  DropdownMenuItem(
                      value: 'Doctor Visit', child: Text('Doctor Visit')),
                  DropdownMenuItem(value: 'Other', child: Text('Other')),
                ],
                onChanged: (v) => category = v ?? 'Medication',
                decoration: const InputDecoration(
                  labelText: 'Category',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(12)),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              InkWell(
                onTap: () async {
                  final picked =
                      await showTimePicker(context: context, initialTime: time);
                  if (picked != null) {
                    setState(() {
                      time = picked;
                    });
                  }
                },
                child: InputDecorator(
                  decoration: const InputDecoration(
                    labelText: 'Time',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(12)),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(time.format(context)),
                      const Icon(Icons.access_time),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF27AE60),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                  onPressed: () async {
                    if (_uid == null) return;
                    final String title = titleController.text.trim().isEmpty
                        ? 'Untitled'
                        : titleController.text.trim();
                    final int minutes = time.hour * 60 + time.minute;
                    final Map<String, dynamic> data = {
                      'title': title,
                      'category': category,
                      'timeMinutes': minutes,
                      'updatedAt': FieldValue.serverTimestamp(),
                    };
                    await FirestoreService.instance.addOrUpdateReminder(
                      uid: _uid!,
                      id: existingId,
                      data: data,
                    );
                    Navigator.pop(context);
                  },
                  child: const Text('Save Reminder'),
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        );
      },
    );
  }

  /// ✅ Helper function: convert minutes to TimeOfDay
  TimeOfDay _timeOfDayFromMinutes(int minutes) {
    final int hour = minutes ~/ 60;
    final int minute = minutes % 60;
    return TimeOfDay(hour: hour, minute: minute);
  }

  IconData _categoryIcon(String category) {
    switch (category) {
      case 'Medication':
        return Icons.medication;
      case 'Doctor Visit':
        return Icons.local_hospital;
      default:
        return Icons.notifications_active;
    }
  }

  Color _categoryColor(String category) {
    switch (category) {
      case 'Medication':
        return const Color(0xFF27AE60);
      case 'Doctor Visit':
        return const Color(0xFF3498DB);
      default:
        return const Color(0xFFF39C12);
    }
  }
}
