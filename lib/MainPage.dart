import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:date_time_picker/date_time_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:prescription_richard_herman/ConfirmationPage.dart';
import 'package:prescription_richard_herman/PrescriptionDetail.dart';
import 'package:barcode_scan/barcode_scan.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MainPage extends StatefulWidget {
  @override
  _MainPageState createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  var firestore;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    firestore = Firestore.instance;
    Timer(
        Duration(seconds: 3),
        () => showDialog(
            context: context,
            builder: (context) => AlertDialog(
                title: Text("Swipe left  or right to remove prescription."))));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder(
          future: SharedPreferences.getInstance(),
          builder: (context, pref) {
            if (!pref.hasData) {
              return Center(child: CircularProgressIndicator());
            } else {
              var phone_uid = pref.data.getString("phone_uid");
              if (phone_uid == null) {
                print("hjere");
                phone_uid = DateTime.now().millisecondsSinceEpoch.toString();
                pref.data.setString("phone_uid", phone_uid);
              }
              return SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            backgroundImage: NetworkImage(
                                'https://upload.wikimedia.org/wikipedia/commons/thumb/7/7e/Circle-icons-profile.svg/1200px-Circle-icons-profile.svg.png'),
                            maxRadius: 50,
                          ),
                          Spacer(),
                          RaisedButton(
                            shape: RoundedRectangleBorder(
                                borderRadius:
                                    BorderRadius.all(Radius.circular(5))),
                            child: Row(children: [
                              Icon(Icons.calendar_view_day),
                              Text("QRCode")
                            ]),
                            onPressed: () async {
                              var result = await BarcodeScanner.scan();
                              if (result.rawContent.length < 2) {
                              } else {
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) => ConfirmationPage(
                                            rawContent: result.rawContent,
                                            phone_uid: phone_uid)));
                              }
                            },
                          )
                        ],
                      ),
                      Expanded(
                        child: StreamBuilder<QuerySnapshot>(
                            stream: firestore
                                .collection("prescriptions")
                                .orderBy("scanDate", descending: true)
                                .snapshots(),
                            builder: (context, snapshot) {
                              if (!snapshot.hasData) {
                                print(snapshot.toString());
                                return LinearProgressIndicator();
                              } else {
                                var documents = snapshot.data.documents;
                                var filterDocuments = [];
                                if (documents.length > 0) {
                                  for (dynamic document in documents) {
                                    if (document['phone_uid'] == phone_uid) {
                                      filterDocuments.add(document);
                                    }
                                  }
                                }
                                return ListView.builder(
                                    itemCount: filterDocuments.length,
                                    itemBuilder: (context, index) {
                                      var key = filterDocuments[index]
                                              ['scanDate']
                                          .toString();
                                      return Dismissible(
                                        key: Key(key),
                                        background: Container(
                                          color: Colors.red,
                                          child: Icon(Icons.cancel),
                                        ),
                                        onDismissed: (direction) async {
                                          await firestore
                                              .collection("prescriptions")
                                              .document(key)
                                              .delete();
                                          setState(() {});
                                        },
                                        child: Card(
                                          elevation: 5,
                                          child: ListTile(
                                              onTap: () {
                                                Navigator.push(
                                                    context,
                                                    MaterialPageRoute(
                                                        builder: (context) =>
                                                            PrescriptionDetail(
                                                                filterDocuments[
                                                                    index])));
                                              },
                                              title: Text(filterDocuments[index]
                                                  ['drugName']),
                                              leading:
                                                  Text("Drug ${index + 1}"),
                                              trailing: Text(
                                                  "${DateFormat('MM/d/y').format(DateTime.fromMillisecondsSinceEpoch(filterDocuments[index]['scanDate']))}")),
                                        ),
                                      );
                                    });
                              }
                            }),
                      ),
                    ],
                  ),
                ),
              );
            }
          }),
    );
  }
}
