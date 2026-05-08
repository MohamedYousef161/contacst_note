import 'package:contacst_note/Contacst.dart';
import 'package:flutter/material.dart';

class Contacts_Items extends StatelessWidget {
  Contacst contacst;

  Contacts_Items(this.contacst);
  @override
  Widget build(BuildContext context) {
    return Visibility(
        visible: contacst.isVisible,
        child: Container(
          padding: EdgeInsets.all(20),
          decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(30)
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text("Name: ${contacst.Name}" ,
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              SizedBox(
                height: 15,
              ),
              Text("Phone: ${contacst.num}" ,
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ],
          ),
        )
    );
  }
}