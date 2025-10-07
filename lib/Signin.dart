import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:prescription_richard_herman/FacebookNewsFeed.dart';
import 'package:prescription_richard_herman/FacebookNewsFeedCloudFirestore.dart';
import 'package:prescription_richard_herman/FacebookPost.dart';
import 'package:prescription_richard_herman/NewPost.dart';

import 'MainPage.dart';
import 'SignUp.dart';

var currentEmail = "";

class Signin extends StatefulWidget {
  @override
  _SigninState createState() => _SigninState();
}

class _SigninState extends State<Signin> {
  var firebaseAuth = FirebaseAuth.instance;
  var emailController = TextEditingController();
  var passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: Container(),
        title: Text("Sign In"),
        backgroundColor: Colors.grey,
      ),
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: Column(children: [
          Expanded(
            flex: 40,
            child: Container(
              child: Image.asset("assets/logo.png"),
            ),
          ),
          Expanded(
            flex: 15,
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: 20),
              child: TextField(
                controller: emailController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: "Email",
                ),
              ),
            ),
          ),
          Expanded(
            flex: 15,
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: 20),
              child: TextField(
                controller: passwordController,
                obscureText: true,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: "Password",
                ),
              ),
            ),
          ),
          Expanded(
            flex: 40,
            child: Container(
              alignment: Alignment.topCenter,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  RaisedButton(
                    child: Text("Sign In"),
                    shape: StadiumBorder(),
                    onPressed: () {
                      firebaseAuth
                          .signInWithEmailAndPassword(
                              email: emailController.text,
                              password: passwordController.text)
                          .then((value) {
                        currentEmail = emailController.text;
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => MainPage()));
                      }).catchError((onError) {
                        showDialog(
                            context: context,
                            builder: (context) => AlertDialog(
                                  title: Text(onError.message),
                                  actions: [
                                    RaisedButton(
                                      child: Text("Confirm"),
                                      onPressed: () {
                                        Navigator.pop(context);
                                      },
                                    )
                                  ],
                                ));
                      });
                    },
                  ),
                  RaisedButton(
                    child: Text("Sign Up"),
                    shape: StadiumBorder(),
                    onPressed: () {
                      Navigator.push(context,
                          MaterialPageRoute(builder: (context) => SignUp()));
                    },
                  ),
                ],
              ),
            ),
          )
        ]),
      ),
    );
  }
}
