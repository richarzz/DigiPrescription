import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:prescription_richard_herman/FacebookPost.dart';

class FacebookNewsFeed extends StatefulWidget {
  @override
  _FacebookNewsFeedState createState() => _FacebookNewsFeedState();
}

class _FacebookNewsFeedState extends State<FacebookNewsFeed> {

  var firestore = Firestore.instance;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("News Feed"),
      ),
      );
  }
}
