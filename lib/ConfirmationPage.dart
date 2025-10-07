import 'dart:convert';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import 'Signin.dart';


class ConfirmationPage extends StatefulWidget {
  var rawContent;
  var phone_uid;
  ConfirmationPage({this.rawContent, this.phone_uid});
  @override
  _ConfirmationPageState createState() => _ConfirmationPageState();
}

class _ConfirmationPageState extends State<ConfirmationPage> {

  var drugNameController = TextEditingController();
  var drugDescriptionController = TextEditingController();
  var drugInstructionController = TextEditingController();
  var drugInfoUrlController = TextEditingController();
  var firestore = Firestore.instance;
  var scanDate;


  @override
  void initState() {
    // TODO: implement initState
    var rawContent = json.decode(widget.rawContent);
    drugNameController.text = rawContent['drugName'];
    drugDescriptionController.text = rawContent['drugDescription'];
    drugInstructionController.text = rawContent['drugInstruction'];
    drugInfoUrlController.text = rawContent['drugInfoUrl'];
    scanDate = DateTime.now().millisecondsSinceEpoch;
  }

  @override
  Widget build(BuildContext context) {


    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.symmetric(horizontal: 20),
              margin: EdgeInsets.symmetric(vertical: 10),
              child: TextField(
                controller: drugNameController,
                decoration: InputDecoration(
                  hintText: 'Drug Name',
                  border: OutlineInputBorder()
                ),
              ),
            ),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 20),
              margin: EdgeInsets.symmetric(vertical: 10),
              child: TextField(
                controller: drugDescriptionController,
                decoration: InputDecoration(
                    hintText: 'Drug Description',
                    border: OutlineInputBorder()
                ),
              ),
            ),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 20),
              margin: EdgeInsets.symmetric(vertical: 10),
              child: TextField(
                controller: drugInstructionController,
                decoration: InputDecoration(
                    hintText: 'Drug Instruction',
                    border: OutlineInputBorder()
                ),
              ),
            ),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 20),
              margin: EdgeInsets.symmetric(vertical: 10),
              child: TextField(
                controller: drugInfoUrlController,
                decoration: InputDecoration(
                    hintText: 'Drug Info Website',
                    border: OutlineInputBorder()
                ),
              ),
            ),

            Container(
              margin: EdgeInsets.symmetric(vertical: 10),
              child: RaisedButton(
                child: Text("Confirm"),
                onPressed: (){
                  firestore.collection("prescriptions").document(scanDate.toString()).setData(
                    {
                      'scanDate': scanDate,
                      'drugName': drugNameController.text,
                      'drugDescription': drugDescriptionController.text,
                      'drugInstruction': drugInstructionController.text,
                      'drugInfoUrl': drugInfoUrlController.text,
                      'phone_uid': widget.phone_uid,
                    }
                  ).then((value) {
                    Navigator.pop(context);
                  });
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}
