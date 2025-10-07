import 'package:flutter/material.dart';

class FacebookPost extends StatefulWidget {

  var profileImage;
  var profileName;
  var postTime;
  var postComment;
  var postImage;
  var likeCount;
  var commentCount;
  var shareCount;

  FacebookPost({this.profileImage, this.profileName, this.postTime, this.postComment, this.postImage, this.likeCount, this.commentCount, this.shareCount});



  @override
  _FacebookPostState createState() => _FacebookPostState();
}

class _FacebookPostState extends State<FacebookPost> {
  @override
  Widget build(BuildContext context) {
    return Container(
          height: 400,
          color: Colors.white,
          child: Column(
            children: [
              Expanded(
                flex: 15,
                child: Container(
                  child: Row(
                    children: [
                      Container(
                        margin: EdgeInsets.only(left: 10,right: 15),
                        child: CircleAvatar(
                          backgroundImage: NetworkImage(widget.profileImage),
                        ),
                      ),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(widget.profileName),
                          Text("${widget.postTime} min ")
                        ],
                      ),
                      Spacer(),
                      Icon(Icons.more_horiz),
                    ],
                  ),
                ),
              ),
              Expanded(
                flex: 15,
                child: Container(
                  alignment: Alignment.topLeft,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [Text(widget.postComment),]
                  ),
                ),
              ),
              Expanded(
                flex: 50,
                child: Container(
                  width: MediaQuery.of(context).size.width,
                  child: Image.network(widget.postImage,
                  fit: BoxFit.fill,
                  ),
                ),
              ),
              Expanded(
                flex: 8,
                child: Container(
                  decoration: BoxDecoration(
                    border: Border(bottom: BorderSide(color: Colors.grey))
                  ),
                  child: Row(
                    children: [
                      Container(
                        margin: EdgeInsets.only(left: 5,right: 5),
                      ),
                      CircleAvatar(
                        child: Icon(Icons.thumb_up),
                        radius: 15,
                      ),
                      CircleAvatar(
                        child: Icon(Icons.favorite),
                        radius: 15,
                        backgroundColor: Colors.red,
                      ),
                      Container(
                        margin: EdgeInsets.only(left: 10),
                          child: Text("${widget.likeCount} Likes"),
                      ),
                      Expanded(
                        child: Container(
                          alignment: Alignment.centerRight,
                          child: Text ("${widget.commentCount} Comments ${widget.shareCount} Shares"),
                        ),
                      )
                    ],
                  ),
                ),
              ),
              Expanded(
                flex: 12,
                child: Container(
                  child: Row(
                    children: [
                      Expanded(
                        child: FlatButton(
                          onPressed: (){},
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.thumb_up),
                              Text("Like")
                            ],
                          ),
                        ),
                      ),
                      Expanded(
                        child: FlatButton(
                          onPressed: (){},
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.comment),
                              Text("Comment")
                            ],
                          ),
                        ),
                      ),
                      Expanded(
                        child: FlatButton(
                          onPressed: (){},
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.share),
                              Text("Share")
                            ],
                          ),
                        ),
                      ),
            ],
          ),
        ),
      ),
    ]));
  }
}
