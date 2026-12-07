import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:tipped_cow/utils.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  dynamic _image;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text('Tipped Cow'),
        ),
        body: Center(
            child: Column(
          children: [
            const Text('Welcome to Tipped Cow!'),
            _image != null
                ? SizedBox(height: 400, width: 400, child: Image.file(_image))
                : Container()
          ],
        )),
        floatingActionButton: FloatingActionButton(
          onPressed: () async {
            Image? newImage = await getImageFromGallery();
            setState(() {
              _image = newImage;
              if (kDebugMode) {
                print('hello');
              }
            });
          },
          child: const Icon(Icons.add),
        ));
  }
}
