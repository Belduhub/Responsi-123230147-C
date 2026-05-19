import 'package:hive/hive.dart';

part 'cart_model.g.dart';

@HiveType(typeId: 0)
class CartModel extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String name;

  @HiveField(2)
  final double rating;

  @HiveField(3)
  final String backgroundImage;

  @HiveField(4)
  int qty;

  @HiveField(5)
  final String username;

  CartModel({
    required this.id,
    required this.name,
    required this.rating,
    required this.backgroundImage,
    required this.qty,
    required this.username,
  });
}
