
class Doctor {
  final int id;
  final String name;
  final String city;
  final String phone;

  Doctor({
    required this.id,
    required this.name,
    required this.city,
    required this.phone,
  });

  factory Doctor.fromJson(Map<String, dynamic> json) {
    return Doctor(
      id: json['id'],
      name: json['name'],
      city: json['address']['city'],
      phone: json['phone'],
    );
  }
}

