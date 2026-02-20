import 'package:hive/hive.dart';

part 'trip.g.dart';

@HiveType(typeId: 0)
class Trip extends HiveObject {

  @HiveField(0)
  final String id;

  @HiveField(1)
  final String title;

  @HiveField(2)
  final String destination;

  @HiveField(3)
  final int price;

  @HiveField(4)
  final String description;

  Trip({
    required this.id,
    required this.title,
    required this.destination,
    required this.price,
    required this.description,
  });
}