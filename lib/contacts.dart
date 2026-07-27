class Contacst {
  int? id;
  String Name;
  String num;
  bool isVisible;

  Contacst({
    this.id,
    required this.Name,
    required this.num,
    required this.isVisible,
  });

  Map<String, dynamic> toMap() {
    return {
      "id": id,
      "name": Name,
      "phone": num,
    };
  }

  factory Contacst.fromMap(Map<String, dynamic> map) {
    return Contacst(
      id: map["id"],
      Name: map["name"],
      num: map["phone"],
      isVisible: true,
    );
  }
}