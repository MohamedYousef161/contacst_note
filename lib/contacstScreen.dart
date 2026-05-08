import 'package:contacst_note/contacts.dart';
import 'package:contacst_note/contacts_Items.dart';
import 'package:flutter/material.dart';

class Home_Screen extends StatefulWidget {
  @override
  State<Home_Screen> createState() => _Home_ScreenState();
}

class _Home_ScreenState extends State<Home_Screen> {
  final _Key1 = GlobalKey<FormState>();

  List<Contacst> contacstlist = [];

  int selectedIndex = -1;

  bool isAddPressed = false;

  bool isdelPressed = false;

  bool isSearching = false;
  String Search = "";

  TextEditingController nameController = new TextEditingController();

  TextEditingController phoneController = new TextEditingController();

  @override
  Widget build(BuildContext context) {
    final filteredList = contacstlist
        .where((c) => c.Name.toLowerCase().contains(Search))
        .toList();
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.grey.shade300,
        appBar: AppBar(
          centerTitle: true,
          backgroundColor: Colors.black,
          title:isSearching
            ? TextFormField(
            autofocus: true,
            style: TextStyle(color: Colors.white),
            decoration: InputDecoration(
              hintText: "Search",
              hintStyle: TextStyle(color: Colors.white54)
            ),
            onChanged: (value){
              setState(() {
                Search = value.toLowerCase();
              });
            },
          )
              : Text(
            "My_Contacst ",
            style: TextStyle(
              color: Colors.white,
              fontSize: 25,
              fontWeight: FontWeight.bold,
            ),
          ),
          actions: [
            IconButton(
              icon: Icon(
                isSearching ? Icons.close : Icons.search,
                color: Colors.white,
              ),
              onPressed: () {
                setState(() {
                  isSearching = !isSearching;
                  Search = "";
                });
              },
            ),
          ],
        ),
        body: Form(
          key: _Key1,
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                TextFormField(
                  controller: nameController,
                  style: TextStyle(
                    color: Colors.black,
                    fontStyle: FontStyle.italic,
                    fontSize: 18,
                  ),
                  keyboardType: TextInputType.name,
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.white,
                    hintText: "Enter Your Name Here",
                    suffixIcon: Icon(
                      Icons.edit,
                      color: Colors.blue.shade400,
                    ),
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20)),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please Enter A Name";
                    }
                    return null;
                  },
                ),
                const SizedBox(
                  height: 25,
                ),
                TextFormField(
                  controller: phoneController,
                  style: TextStyle(
                    color: Colors.black,
                    fontStyle: FontStyle.italic,
                    fontSize: 18,
                  ),
                  keyboardType: TextInputType.phone,
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.white,
                    hintText: "Enter A number Here",
                    suffixIcon: Icon(
                      Icons.phone,
                      color: Colors.blue.shade400,
                    ),
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20)),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please Enter Phone_Number";
                    } else if (value.length < 11 || value.length > 11) {
                      return "Enter A Valid Number";
                    }
                    return null;
                  },
                ),
                const SizedBox(
                  height: 25,
                ),
                Row(
                  children: [
                    Expanded(
                      child: AnimatedScale(
                        scale: isAddPressed ? 0.95 : 1,
                        duration: Duration(milliseconds: 100),
                        child: ElevatedButton(
                          onPressed: () async {
                            setState(() {
                              isAddPressed = true;
                            });
                            await Future.delayed(Duration(milliseconds: 100));
                            setState(() {
                              isAddPressed = false;
                            });
                            if (_Key1.currentState!.validate()) {
                              contacstlist.add(
                                Contacst(
                                  Name: nameController.text,
                                  num: phoneController.text,
                                  isVisible: true,
                                ),
                              );
                              nameController.clear();
                              phoneController.clear();
                              setState(() {});
                            }
                          },
                          child: Text(
                            "Add",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.green.shade400,
                              shadowColor: Colors.black12),
                        ),
                      ),
                    ),
                    SizedBox(
                      width: 2.5,
                    ),
                    Expanded(
                      child: AnimatedScale(
                        scale: isdelPressed ? 0.95 : 1,
                        duration: Duration(milliseconds: 100),
                        child: ElevatedButton(
                          onPressed: () async {
                            setState(() {
                              isdelPressed = true;
                            });
                            await Future.delayed(Duration(milliseconds: 100));
                            setState(() {
                              isdelPressed = false;
                            });
                            if (selectedIndex != -1) {
                              contacstlist.removeAt(selectedIndex);
                              selectedIndex = -1;
                            } else if (contacstlist.isNotEmpty) {
                              contacstlist.removeLast();
                            }
                            setState(() {});
                          },
                          child: Text(
                            "Delete",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.red.shade400,
                              shadowColor: Colors.black12),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 25,
                ),
                Expanded(
                    child: ListView.separated(
                      padding: EdgeInsets.all(5),
                  itemCount: filteredList.length,
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      onTap: () {
                        if (selectedIndex == index) {
                          selectedIndex = -1;
                        } else {
                          selectedIndex = index;
                        }
                        setState(() {});
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                        decoration: BoxDecoration(
                            color: selectedIndex == index
                                ? Colors.blue.shade100
                                : Colors.white,
                            borderRadius: BorderRadius.circular(30),
                            border: selectedIndex == index
                                ? Border.all(color: Colors.blue, width: 2)
                                : null,
                            boxShadow: [
                              BoxShadow(
                                  color: selectedIndex == index
                                      ? Colors.blue.withOpacity(0.3)
                                      : Colors.black,
                                  blurRadius: 5,
                                  offset: Offset(0, 3))
                            ]),
                        child: Contacts_Items(filteredList[index]),
                      ),
                    );
                  },
                  separatorBuilder: (context, index) {
                    return SizedBox(height: 20);
                  },
                ))
              ],
            ),
          ),
        ),
      ),
    );
  }
}
