import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'package:tflite/tflite.dart';

class MyHomePage extends StatefulWidget {
  @override
  _MyHomePageState createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  File? _image;
  String result = '';
  ImagePicker? imagePicker;

  @override
  void initState(){

    super.initState();
    imagePicker = ImagePicker();
    loadDataModelFiles();
  }

  loadDataModelFiles() async{
    var output = await Tflite.loadModel(
        model: "assets/model_unquant2.tflite",
        labels: "assets/labels2.txt",
        numThreads: 1,
        isAsset: true,
        useGpuDelegate: false
    );
    print(output);
  }


  doImageClassification() async{
    var recognitions = await Tflite.runModelOnImage(
        path: _image!.path,
        imageMean: 0.0,
        imageStd: 255.0,
        numResults: 1,
        threshold: 0.1,
        asynch: true
    );
    print(recognitions?.length.toString());
    setState(() {
      result = "";
    });
    recognitions?.forEach((element) {
      setState(() {
        print(element.toString());
        result += element["label"];
      });
    });

  }

  Future selectPhoto() async {
    final XFile? pickedFile = await imagePicker?.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _image = File(pickedFile.path);
      });
      doImageClassification();
    }
  }

  Future capturePhoto() async {
    final XFile? pickedFile = await imagePicker?.pickImage(source: ImageSource.camera);
    if (pickedFile != null) {
      setState(() {
        _image = File(pickedFile.path);
      });
      doImageClassification();
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage("images/5.png"),
              fit: BoxFit.cover,
            ),
          ),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: 50), // إضافة مسافة فارغة لرفع العناصر
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: _image != null
                      ? Image.file(_image!, height: 250, width: 250, fit: BoxFit.cover)
                      : Image.asset('images/flagps.png', height: 200, width: 200),
                ),
                SizedBox(height: 20),
                ElevatedButton(
                  onPressed: selectPhoto,
                  child: Text("اختيار صورة"),
                ),
                SizedBox(height: 10),
                ElevatedButton(
                  onPressed: capturePhoto,
                  child: Text("التقاط صورة"),
                ),
                SizedBox(height: 20),
                Text(
                  '$result',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      fontSize: 24,
                      color: Colors.green,
                      backgroundColor: Colors.yellow,
                      fontWeight: FontWeight.bold
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}