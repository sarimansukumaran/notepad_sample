import 'package:flutter/material.dart';
import 'package:notepad_sample/controller/homepage_controller.dart';
import 'package:notepad_sample/notepad_page/notepad_page.dart';
import 'package:provider/provider.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
      await context.read<HomepageController>().getdata();
      ;
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Notepad')),
      body: ListView.separated(
        padding: const EdgeInsets.symmetric(vertical: 16.0),
        shrinkWrap: true,
        itemCount: context.watch<HomepageController>().listofnotes.length,
        itemBuilder: (context, index) {
          return InkWell(
            onLongPress: () async {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: Text("Delete Note"),
                  content: Text("Are you sure you want to delete this note?"),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: Text("Cancel"),
                    ),
                    TextButton(
                      onPressed: () async {
                        await context.read<HomepageController>().deleteData(
                          context
                              .read<HomepageController>()
                              .listofnotes[index]['id'],
                        );
                        Navigator.pop(context);
                      },
                      child: Text("Delete"),
                    ),
                  ],
                ),
              );
            },
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => NotepadPage(
                    isEditing: true,
                    currenttitle: context
                        .watch<HomepageController>()
                        .listofnotes[index]['title'],
                    currentnote: context
                        .watch<HomepageController>()
                        .listofnotes[index]['note'],
                    index: context
                        .watch<HomepageController>()
                        .listofnotes[index]['id'],
                  ),
                ),
              );
              context.watch<HomepageController>().updateData(
                context
                        .watch<HomepageController>()
                        .listofnotes[index]['title'] ??
                    "",
                context
                        .watch<HomepageController>()
                        .listofnotes[index]['note'] ??
                    "",
                context.watch<HomepageController>().listofnotes[index]['id'],
              );
            },
            child: ListTile(
              title: Text(
                context
                        .watch<HomepageController>()
                        .listofnotes[index]['title'] ??
                    "",
              ),
              subtitle: Text(
                context
                        .watch<HomepageController>()
                        .listofnotes[index]['note'] ??
                    "",
              ),
              contentPadding: const EdgeInsets.symmetric(horizontal: 16.0),
            ),
          );
        },
        separatorBuilder: (context, index) => const Divider(),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => NotepadPage(isEditing: false),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
