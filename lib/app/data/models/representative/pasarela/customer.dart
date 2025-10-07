class Customer {
  final String first_name;
  final String last_name;
  final String ci;
  final String email;
  final String address;

  Customer({
    required this.first_name,
    required this.last_name,
    required this.ci,
    required this.email,
    required this.address});

  factory Customer.fromJson(Map<String, dynamic> json) => Customer(
      first_name: json["first_name"],
      last_name: json["last_name"],
      ci: json["ci"],
      email: json["email"],
      address: json["address"]);

  Map<String, dynamic> toJson() => {
    "first_name": first_name,
    "last_name": last_name,
    "ci": ci,
    "email": email,
    "address": address
  };

}