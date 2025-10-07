import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'Signin.dart';

class SignUp extends StatefulWidget {
  @override
  _SignUpState createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  var savedValue = 'Male';
  var fullNameController = TextEditingController();
  var emailController = TextEditingController();
  var passwordController = TextEditingController();
  var ageController = TextEditingController();

  var firebaseAuth = FirebaseAuth.instance;
  var firestore = Firestore.instance;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Sign Up"),
        backgroundColor: Colors.grey,
      ),
      body: Builder(
        builder:(scaffoldContext) =>  SingleChildScrollView(
          child: Container(
            height: MediaQuery.of(context).size.height,
            child: Column(
              children: [
                Container(
                    child: Image.asset('assets/logo.png'),
                ),
                Container(
                  padding: EdgeInsets.only(left:20,right:20 ,top :10 , bottom: 20),
                  child: TextField(
                    controller: fullNameController,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: "Full Name",
                    ),
                  ),
                ),
                Container(
                  padding: EdgeInsets.only(left:20,right:20  , bottom: 20),
                  child: TextField(
                    controller: passwordController,
                    obscureText: true,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: "Password",
                    ),
                  ),
                ),
                Container(
                  padding: EdgeInsets.only(left:20,right:20  , bottom: 20),
                  child: TextField(
                    controller: emailController,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: "Email",
                    ),
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: TextField(
                    controller: ageController,
                    keyboardType: TextInputType.text,
                    maxLength: 3,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: "Age",
                    ),
                  ),
                ),
                Container(
                  width: MediaQuery.of(context).size.width * 0.76,
                  margin: EdgeInsets.only(bottom: 30,),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(5)),
                      shape: BoxShape.rectangle,
                      border: Border.all(color: Colors.grey)),
                  child: DropdownButtonHideUnderline(
                    child: ButtonTheme(
                      alignedDropdown: true,
                      child: DropdownButton<String>(
                        value: savedValue,
                        onChanged: (newValue) {
                          setState(() {
                            savedValue = newValue;
                          });
                        },
                        items: ['Male', 'Female'].map((value) {
                          return DropdownMenuItem(
                            value: value,
                            child: Text(value),
                          );
                        }).toList(),
                      ),
                    ),
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    RaisedButton(
                      child: Text("Cancel"),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      shape: StadiumBorder(),
                    ),
                    RaisedButton(
                      child: Text("Confirm"),
                      onPressed: () {

                        firebaseAuth
                            .createUserWithEmailAndPassword(
                                email: emailController.text,
                                password: passwordController.text)
                            .then((value) {
                          firestore
                              .collection('userInformation')
                              .document(emailController.text)
                              .setData({
                            'fullName': fullNameController.text,
                            'email': emailController.text,
                            'password': passwordController.text,
                            'age': ageController.text,
                            'gender': savedValue
                            }
                          ).then((value) {
                            Scaffold.of(scaffoldContext).showSnackBar(SnackBar(content: Text("The account has been created"),));
                            Timer( Duration(seconds:3),()=> Navigator.pop(context));
                          }).catchError((error) => print(error));

                        }).catchError((error) => print(error));
                      },
                      shape: StadiumBorder(),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
