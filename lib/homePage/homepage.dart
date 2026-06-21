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
      await context.watch<HomepageController>().getdata();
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
          return ListTile(
            title: Text(
              context.read<HomepageController>().listofnotes[index]['title'] ??
                  "",
            ),
            subtitle: Text(
              context.read<HomepageController>().listofnotes[index]['note'] ??
                  "",
            ),
            contentPadding: const EdgeInsets.symmetric(horizontal: 16.0),
            trailing: IconButton(
              icon: const Icon(Icons.delete),
              onPressed: () {
                context.read<HomepageController>().deleteData(
                  context.read<HomepageController>().listofnotes[index]['id'],
                );
              },
            ),
          );
        },
        separatorBuilder: (context, index) => const Divider(),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const NotepadPage()),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
