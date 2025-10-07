import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:date_time_picker/date_time_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'dart:async';
import 'dart:io' show Platform;
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:prescription_richard_herman/NotificationManager.dart';

class PrescriptionDetail extends StatefulWidget {
  var document;
  PrescriptionDetail(this.document);
  @override
  _PrescriptionDetailState createState() => _PrescriptionDetailState();
}

enum TtsState { playing, stopped, paused, continued }

class _PrescriptionDetailState extends State<PrescriptionDetail> {
  var pickedDate = "Not Set";
  var pickedTime = "Not Set";
  var prescriptionInfoController = TextEditingController();
  var drugNameController = TextEditingController();
  var firestore = Firestore.instance;
  var notificationManager = NotificationManager();
  var drugName;

  FlutterTts flutterTts;
  dynamic languages;
  String language;
  double volume = 1.0;
  double pitch = 0.9;
  double rate = 0.4;

  String _newVoiceText;

  TtsState ttsState = TtsState.stopped;

  get isPlaying => ttsState == TtsState.playing;

  get isStopped => ttsState == TtsState.stopped;

  get isPaused => ttsState == TtsState.paused;

  get isContinued => ttsState == TtsState.continued;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    initTts();
    prescriptionInfoController.text = widget.document["drugInstruction"];
    _newVoiceText = widget.document["drugInstruction"];
    drugNameController.text = widget.document['drugName'];
    drugName = widget.document['drugName'];
  }

  initTts() {
    flutterTts = FlutterTts();

    _getLanguages();

    if (!kIsWeb) {
      if (Platform.isAndroid) {
        _getEngines();
      }
    }

    flutterTts.setStartHandler(() {
      setState(() {
        print("Playing");
        ttsState = TtsState.playing;
      });
    });

    flutterTts.setCompletionHandler(() {
      setState(() {
        print("Complete");
        ttsState = TtsState.stopped;
      });
    });

    flutterTts.setCancelHandler(() {
      setState(() {
        print("Cancel");
        ttsState = TtsState.stopped;
      });
    });

    if (kIsWeb || Platform.isIOS) {
      flutterTts.setPauseHandler(() {
        setState(() {
          print("Paused");
          ttsState = TtsState.paused;
        });
      });

      flutterTts.setContinueHandler(() {
        setState(() {
          print("Continued");
          ttsState = TtsState.continued;
        });
      });
    }

    flutterTts.setErrorHandler((msg) {
      setState(() {
        print("error: $msg");
        ttsState = TtsState.stopped;
      });
    });
  }

  Future _getLanguages() async {
    languages = await flutterTts.getLanguages;
    if (languages != null) setState(() => languages);
  }

  Future _getEngines() async {
    var engines = await flutterTts.getEngines;
    if (engines != null) {
      for (dynamic engine in engines) {
        print(engine);
      }
    }
  }

  Future _speak() async {
    await flutterTts.setLanguage('en-US');
    await flutterTts.setVolume(volume);
    await flutterTts.setSpeechRate(rate);
    await flutterTts.setPitch(pitch);

    if (_newVoiceText != null) {
      if (_newVoiceText.isNotEmpty) {
        var result = await flutterTts.speak(_newVoiceText);
        if (result == 1) setState(() => ttsState = TtsState.playing);
      }
    }
  }

  Future _stop() async {
    var result = await flutterTts.stop();
    if (result == 1) setState(() => ttsState = TtsState.stopped);
  }

  Future _pause() async {
    var result = await flutterTts.pause();
    if (result == 1) setState(() => ttsState = TtsState.paused);
  }

  @override
  void dispose() {
    super.dispose();
    flutterTts.stop();
  }

  List<DropdownMenuItem<String>> getLanguageDropDownMenuItems() {
    var items = List<DropdownMenuItem<String>>();
    for (dynamic type in languages) {
      items.add(
          DropdownMenuItem(value: type as String, child: Text(type as String)));
    }
    return items;
  }

  void changedLanguageDropDownItem(String selectedType) {
    setState(() {
      language = selectedType;
      flutterTts.setLanguage(language);
    });
  }

  void _onChange(String text) {
    setState(() {
      _newVoiceText = text;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          padding: EdgeInsets.all(15),
          child: Builder(
            builder:(scaffoldContext)=> Column(
              children: [
                Card(
                  elevation: 10,
                  child: ListTile(
                    title: InkWell(
                      child: Text("$drugName"),
                      onTap: () {
                        showDialog(
                            context: context,
                            builder: (context) => AlertDialog(
                                  title: Text("Change Drug Name? "),
                                  content: TextField(
                                    controller: drugNameController,
                                    decoration: InputDecoration(
                                        border: OutlineInputBorder()),
                                  ),
                                  actions: [
                                    FlatButton(
                                      child: Text('Cancel'),
                                      onPressed: () {
                                        Navigator.pop(context);
                                      },
                                    ),
                                    FlatButton(
                                      child: Text('Save'),
                                      onPressed: () {
                                        firestore
                                            .collection("prescriptions")
                                            .document(widget.document["scanDate"]
                                                .toString())
                                            .updateData({
                                          'drugName': drugNameController.text
                                        });

                                        setState(() {
                                          drugName = drugNameController.text;
                                        });
                                        Navigator.pop(context);
                                      },
                                    ),
                                  ],
                                ));
                      },
                    ),
                    leading: Text("Drug"),
                    trailing: Text(
                        " ${DateFormat('MM/d/y').format(DateTime.fromMillisecondsSinceEpoch(widget.document['scanDate']))}"),
                  ),
                ),
                Container(
                  
                  width: MediaQuery.of(context).size.width,
                  child:Card(
                    child:Container(padding:EdgeInsets.all(10),child: Text("Drug Drescription: \n\n\t\t${widget.document['drugDescription']}"))
                  )

                ),
                Expanded(
                  child: Card(
                    color: Colors.grey[400],
                    child: TextField(
                      controller: prescriptionInfoController,
                      onChanged: (String value) {
                        _onChange(value);
                      },
                      textAlignVertical: TextAlignVertical.top,
                      expands: true,
                      maxLines: null,
                      keyboardType: TextInputType.text,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: "Prescription info",
                      ),
                    ),
                  ),
                ),
                Container(
                  padding: EdgeInsets.all(15),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      RaisedButton(
                        child: Text("Read Info"),
                        onPressed: () {
                          _speak();
                        },
                      ),
                      RaisedButton(
                        child: Text("Save Info"),
                        onPressed: () {
                          if (widget.document["drugInstruction"] !=
                              prescriptionInfoController.text) {
                            firestore
                                .collection("prescriptions")
                                .document(widget.document["scanDate"].toString())
                                .updateData({
                              'drugInstruction': prescriptionInfoController.text
                            });
                            Scaffold.of(scaffoldContext).showSnackBar(SnackBar(content: Text("The Prescription Info has been saved."),behavior: SnackBarBehavior.floating,));
                          }
                          else{
                            Scaffold.of(scaffoldContext).showSnackBar(SnackBar(content: Text("Same Info will not be saved."),behavior: SnackBarBehavior.floating,));
                          }
                        },
                      )
                    ],
                  ),
                ),
                RaisedButton(
                  child: Text("Set Reminder"),
                  onPressed: () {
                    showDialog(
                        context: scaffoldContext,
                        barrierDismissible: false,
                        builder: (context) => StatefulBuilder(
                              builder: (context, setState) => AlertDialog(
                                title: Text('Set Reminder'),
                                content: SingleChildScrollView(
                                  child: ListBody(
                                    children: <Widget>[
                                      Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text("Date: ${pickedDate}"),
                                            RaisedButton(
                                              child: Text("Set Date"),
                                              onPressed: () async {
                                                var selectedDate =
                                                    await showDatePicker(
                                                        context: context,
                                                        initialDate:
                                                            DateTime.now(),
                                                        firstDate:
                                                            DateTime(2015, 8),
                                                        lastDate: DateTime(2101),
                                                        builder:
                                                            (context, child) {
                                                          return Theme(
                                                            data: ThemeData(),
                                                            child: child,
                                                          );
                                                        });
                                                if (selectedDate != null) {
                                                  setState(() {
                                                    pickedDate =
                                                        "${selectedDate.month}/${selectedDate.day}/${selectedDate.year}";
                                                    print(pickedDate);
                                                  });
                                                }
                                              },
                                            ),
                                          ]),
                                      Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text("Time: ${pickedTime}"),
                                            RaisedButton(
                                              child: Text("Set Time"),
                                              onPressed: () async {
                                                await showTimePicker(
                                                  context: context,
                                                  initialTime: TimeOfDay.now(),
                                                ).then((value) {
                                                  setState(() {
                                                    pickedTime =
                                                        "${value.hour} : ${value.minute}";
                                                  });
                                                });
                                              },
                                            ),
                                          ]),
                                    ],
                                  ),
                                ),
                                actions: [
                                  FlatButton(
                                    child: Text('Cancel'),
                                    onPressed: () {
                                      Navigator.of(context).pop();
                                    },
                                  ),
                                  FlatButton(
                                    child: Text('Save'),
                                    onPressed: () {
                                      if (pickedTime != "Not Set") {
                                        notificationManager.showNotificationDaily(
                                            0,
                                            'Reminder',
                                            "Please Take your ${widget.document['drugName']}!",
                                            int.parse(
                                                pickedTime.split(":")[0].trim()),
                                            int.parse(
                                                pickedTime.split(":")[1].trim()));
                                        Scaffold.of(scaffoldContext).showSnackBar(SnackBar(content: Text('You have set a reminder at ${int.parse(
                                            pickedTime.split(":")[0].trim())} : ${int.parse(
                                            pickedTime.split(":")[1].trim())} '),behavior: SnackBarBehavior.floating,));
                                      }
                                      Navigator.of(context).pop();
                                    },
                                  ),
                                ],
                              ),
                            ));
                  },
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
