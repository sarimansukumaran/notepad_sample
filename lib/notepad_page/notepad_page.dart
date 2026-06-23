import 'package:flutter/material.dart';
import 'package:notepad_sample/controller/homepage_controller.dart';
import 'package:provider/provider.dart';

class NotepadPage extends StatelessWidget {
  NotepadPage({
    required this.isEditing,
    this.currenttitle,
    this.currentnote,
    this.index,
    super.key,
  });

  final bool isEditing;
  String? currenttitle;
  String? currentnote;
  num? index;

  final TextEditingController titleController = TextEditingController();

  final TextEditingController noteController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    if (isEditing) {
      titleController.text = currenttitle ?? "";
      noteController.text = currentnote ?? "";
    }
    return Scaffold(
      appBar: AppBar(title: Text('Notepad')),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              decoration: InputDecoration(
                labelText: 'Title',
                border: OutlineInputBorder(),
              ),
              textInputAction: TextInputAction.next,
            ),
            SizedBox(height: 12),
            Expanded(
              child: TextField(
                controller: noteController,
                decoration: InputDecoration(
                  labelText: 'Note',
                  alignLabelWithHint: true,
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.multiline,
                maxLines: null,
                expands: true,
                textAlignVertical: TextAlignVertical.top,
              ),
            ),
            SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: Text('Cancel'),
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () async {
                      if (isEditing) {
                        await context.read<HomepageController>().updateData(
                          titleController.text,
                          noteController.text,
                          index!,
                        );
                      } else {
                        if (titleController.text.isEmpty &&
                            noteController.text.isEmpty) {
                          Navigator.pop(context);
                          return;
                        }
                        await context.read<HomepageController>().addData(
                          titleController.text,
                          noteController.text,
                        );
                      }

                      Navigator.pop(context);
                    },
                    child: Text('Save'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
