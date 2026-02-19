class Contact {
  int? id;
  String name;
  String phone;
  String? email;
  int isFavorite;

  Contact({
    this.id,
    required this.name,
    required this.phone,
    this.email,
    this.isFavorite = 0,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'phone': phone,
      'email': email,
      'isFavorite': isFavorite,
    };
  }

  factory Contact.fromMap(Map<String, dynamic> map) {
    return Contact(
      id: map['id'],
      name: map['name'],
      phone: map['phone'],
      email: map['email'],
      isFavorite: map['isFavorite'],
    );
  }
}
