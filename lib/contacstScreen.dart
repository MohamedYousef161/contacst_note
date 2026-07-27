import 'package:contacst_note/CustomButton.dart';
import 'package:contacst_note/CustomTextField.dart';
import 'package:contacst_note/Validators.dart';
import 'package:contacst_note/contact_card.dart';
import 'package:contacst_note/contacts.dart';
import 'package:contacst_note/search_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:contacst_note/db/crud.dart';

class Home_Screen extends StatefulWidget {
  @override
  State<Home_Screen> createState() => _Home_ScreenState();
}

class _Home_ScreenState extends State<Home_Screen> {
  final _Key1 = GlobalKey<FormState>();

  final List<Contacst> contacstlist = [];

  int selectedIndex = -1;
  bool isAddPressed = false;
  bool isdelPressed = false;
  bool isSearching = false;
  String search = "";

  Future<void> addContact() async {
    setState(() => isAddPressed = true);

    await Future.delayed(const Duration(milliseconds: 100));

    setState(() => isAddPressed = false);

    if (_Key1.currentState!.validate()) {
      await Crud.insertContact(
        Contacst(
          Name: nameController.text,
          num: phoneController.text,
          isVisible: true,
        ),
      );

      await loadContacts();

      nameController.clear();
      phoneController.clear();
    }
  }

  Future<void> deleteContact() async {
    setState(() => isdelPressed = true);

    await Future.delayed(const Duration(milliseconds: 100));

    setState(() => isdelPressed = false);

    if (contacstlist.isEmpty) return;

    if (selectedIndex != -1) {
      await Crud.deleteContact(
        contacstlist[selectedIndex].id!,
      );

      selectedIndex = -1;
    } else {
      await Crud.deleteContact(
        contacstlist.last.id!,
      );
    }

    await loadContacts();
  }

  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  Future<void> loadContacts() async {
    contacstlist.clear();
    contacstlist.addAll(await Crud.getContacts());
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    loadContacts();
  }

  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filteredList = contacstlist
        .where((c) => c.Name.toLowerCase().contains(search))
        .toList();
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.grey.shade300,
        appBar: SearchAppBar(
            isSearching: isSearching,
            onChanged: (value) {
              setState(() {
                search = value.toLowerCase();
              });
            },
            onSearchPressed: () {
              setState(() {
                isSearching = !isSearching;
                search = "";
              });
            }),
        body: Form(
          key: _Key1,
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                Customtextfield(
                    controller: nameController,
                    keybordType: TextInputType.name,
                    hintText: "Enter a Name Here",
                    icon: Icons.edit,
                    validator: Validators.validateName),
                const SizedBox(
                  height: 25,
                ),
                Customtextfield(
                    controller: phoneController,
                    keybordType: TextInputType.phone,
                    hintText: "Enter a number",
                    icon: Icons.phone,
                    validator: Validators.validatePhone),
                const SizedBox(
                  height: 25,
                ),
                Row(
                  children: [
                    Expanded(
                      child: Custombutton(
                        isPressed: isAddPressed,
                        text: "Add",
                        color: Colors.green.shade400,
                        onPressed: addContact,
                      ),
                    ),
                    SizedBox(
                      width: 2.5,
                    ),
                    Expanded(
                        child: Custombutton(
                            isPressed: isdelPressed,
                            text: "Delete",
                            color: Colors.red.shade400,
                            onPressed: deleteContact)),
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
                    return ContactCard(
                        contact: filteredList[index],
                        isSelected: selectedIndex == index,
                        onTap: () {
                          setState(() {
                            if (selectedIndex == index) {
                              selectedIndex = -1;
                            } else {
                              selectedIndex = index;
                            }
                          });
                        });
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
