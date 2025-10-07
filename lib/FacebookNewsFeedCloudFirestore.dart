import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:prescription_richard_herman/FacebookPost.dart';
import 'package:prescription_richard_herman/NewPost.dart';

class FacebookNewsFeedCloudFirestore extends StatefulWidget {
  @override
  _FacebookNewsFeedCloudFirestoreState createState() =>
      _FacebookNewsFeedCloudFirestoreState();
}

class _FacebookNewsFeedCloudFirestoreState
    extends State<FacebookNewsFeedCloudFirestore> {
  var firestore = Firestore.instance;
  var usernameController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("News Feed"),
        actions: [
          IconButton(
            icon: Icon(Icons.add),
            onPressed: () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => NewPost(),
                  ));
            },
          )
        ],
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: firestore.collection('newsfeed').snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return LinearProgressIndicator();
          } else {
            var documentCount = snapshot.data.documents.length;
            return ListView.builder(
              itemCount: documentCount,
              itemBuilder: (context, index) {
                var document = snapshot.data.documents[index];

                return FacebookPost(
                  profileImage: document['profileImage'],
                  profileName: document['profileName'],
                  postComment: document['postComment'],
                  postImage: document['postImage'],
                  postTime: document['postTime'],
                  shareCount: document['shareCount'],
                  likeCount: document['likeCount'],
                  commentCount: document['commentCount'],
                );
              },
            );
          }
        },
      ),
    );
  }
}
