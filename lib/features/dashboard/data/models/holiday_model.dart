import '../../domain/entities/holiday_entity.dart';

class HolidayModel extends HolidayEntity {
  const HolidayModel({
    required super.id,
    required super.name,
    required super.date,
    required super.type,
    super.description,
  });

  factory HolidayModel.fromJson(Map<String, dynamic> json) {
    return HolidayModel(
      id: json['id']?.toString() ?? '',
      name: json['name'] as String? ?? '',
      date: DateTime.parse(json['date'] as String),
      type: json['type'] as String? ?? 'National',
      description: json['description'] as String?,
    );
  }

  static List<HolidayModel> mockList() {
    return [
      HolidayModel(
        id: 'hol_001',
        name: 'Tamil New Year',
        date: DateTime(2026, 4, 14),
        type: 'Regional',
        description: 'Puthandu — Tamil New Year celebration',
      ),
      HolidayModel(
        id: 'hol_002',
        name: 'Labour Day',
        date: DateTime(2026, 5, 1),
        type: 'National',
        description: 'International Workers Day',
      ),
      HolidayModel(
        id: 'hol_003',
        name: 'Independence Day',
        date: DateTime(2026, 8, 15),
        type: 'National',
        description: '80th Independence Day of India',
      ),
      HolidayModel(
        id: 'hol_004',
        name: 'Gandhi Jayanti',
        date: DateTime(2026, 10, 2),
        type: 'National',
        description: 'Birthday of Mahatma Gandhi',
      ),
      HolidayModel(
        id: 'hol_005',
        name: 'Diwali',
        date: DateTime(2026, 11, 8),
        type: 'National',
        description: 'Festival of Lights',
      ),
    ];
  }
}
