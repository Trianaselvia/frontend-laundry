class OrderModel {
  final int id;
  final String username;
  final int status;
  final int? total;

  OrderModel({
    required this.id,
    required this.username,
    required this.status,
    this.total,
  });

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      id: json['id'],
      username: json['username'],
      status: json['status'],
      total: json['total'], // bisa null kalau belum diproses
    );
  }
}
