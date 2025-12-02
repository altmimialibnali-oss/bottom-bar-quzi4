
import 'package:flutter/material.dart';

class Textfild extends StatefulWidget {
  const Textfild({super.key});


  @override
  State<Textfild> createState() => _TextfildState();
}

class _TextfildState extends State<Textfild> {
  TextEditingController textEditingController = TextEditingController();
  TextEditingController textEditingController1=TextEditingController();
  void loge_in(){
    setState(() {
      textEditingController1.text=textEditingController.text;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 22,),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 17),
          child: TextField(
              controller: textEditingController,
              decoration: InputDecoration(
                labelText: 'Enter the Name',
                hintText:'Marwan' ,
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(40.0)
                ),
              )

          ),
        ),
        SizedBox(height: 22,),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 17),
          child: TextField(
            readOnly: true,
            controller: textEditingController1,
            decoration: InputDecoration(
                labelText: 'the name is',
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(40.0)
                )
            ),
          ),
        ),
        SizedBox(height: 11,),
        ElevatedButton(   style: ElevatedButton.styleFrom(
          backgroundColor: Colors.grey.shade300,
        ), onPressed: loge_in, child: Text('Submit')),
      ],
    );
  }
}

