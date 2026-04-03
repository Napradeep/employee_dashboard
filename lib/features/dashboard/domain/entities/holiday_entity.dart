import 'package:equatable/equatable.dart';

class HolidayEntity extends Equatable {
  final String id;
  final String name;
  final DateTime date;
  final String type; // National, Regional, Optional
  final String? description;

  const HolidayEntity({
    required this.id,
    required this.name,
    required this.date,
    required this.type,
    this.description,
  });

  @override
  List<Object?> get props => [id, name, date, type, description];
}
