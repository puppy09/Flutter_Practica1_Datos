import 'package:flutter/material.dart';

showAlertDialog(BuildContext context, String msg, String titulo, String botonOK, String botonCancel) {
  // set up the buttons
  Widget okButton = TextButton(
    child: Text(botonOK),
    onPressed: () {
      Navigator.of(context).pop();
    },
  );
  Widget cancelButton = ElevatedButton(onPressed: () {}, child: Text(botonCancel));

  Widget btnOK = ElevatedButton(onPressed: () {Navigator.of(context).pop();}, child: Text(botonOK));

  // set up the AlertDialog
  AlertDialog alert = AlertDialog(
    title: Text(titulo),
    content: Text(msg),
    actions: [
      cancelButton,
      okButton,
    ],
  );

  // show the dialog
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return alert;
    },
  );
}