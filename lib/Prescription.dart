import 'package:flutter/cupertino.dart';

class Prescription {
  var patientName;
  var DOB;
  var drugName;
  var drugDescription;
  var instuction;
  var url;
  var scanDate;

  Prescription(
      {@required this.patientName,
      @required this.DOB,
      @required this.drugName,
      @required this.drugDescription,
      @required this.instuction,
      @required this.url,
      @required this.scanDate});
}
