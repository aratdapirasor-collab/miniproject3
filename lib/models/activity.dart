import 'package:flutter/material.dart';

enum ActivityCategory {
  academic,
  workshop,
  volunteer,
  sports,
  culture;

  String get label {
    switch (this) {
      case ActivityCategory.academic:
        return 'วิชาการ';
      case ActivityCategory.workshop:
        return 'เวิร์กชอป';
      case ActivityCategory.volunteer:
        return 'จิตอาสา';
      case ActivityCategory.sports:
        return 'กีฬา';
      case ActivityCategory.culture:
        return 'ศิลปวัฒนธรรม';
    }
  }

  IconData get icon {
    switch (this) {
      case ActivityCategory.academic:
        return Icons.school_rounded;
      case ActivityCategory.workshop:
        return Icons.code_rounded;
      case ActivityCategory.volunteer:
        return Icons.volunteer_activism_rounded;
      case ActivityCategory.sports:
        return Icons.directions_run_rounded;
      case ActivityCategory.culture:
        return Icons.palette_rounded;
    }
  }

  Color get primaryColor {
    switch (this) {
      case ActivityCategory.academic:
        return const Color(0xFF2563EB);
      case ActivityCategory.workshop:
        return const Color(0xFF7C3AED);
      case ActivityCategory.volunteer:
        return const Color(0xFF059669);
      case ActivityCategory.sports:
        return const Color(0xFFEA580C);
      case ActivityCategory.culture:
        return const Color(0xFFDB2777);
    }
  }

  Color get secondaryColor {
    switch (this) {
      case ActivityCategory.academic:
        return const Color(0xFF38BDF8);
      case ActivityCategory.workshop:
        return const Color(0xFFA78BFA);
      case ActivityCategory.volunteer:
        return const Color(0xFF34D399);
      case ActivityCategory.sports:
        return const Color(0xFFFB923C);
      case ActivityCategory.culture:
        return const Color(0xFFF472B6);
    }
  }
}

enum ActivityStatus {
  open,
  almostFull,
  registered,
  closed;

  String get label {
    switch (this) {
      case ActivityStatus.open:
        return 'เปิดรับสมัคร';
      case ActivityStatus.almostFull:
        return 'ใกล้เต็ม';
      case ActivityStatus.registered:
        return 'ลงทะเบียนแล้ว';
      case ActivityStatus.closed:
        return 'ปิดรับสมัคร';
    }
  }

  Color get foregroundColor {
    switch (this) {
      case ActivityStatus.open:
        return const Color(0xFF047857);
      case ActivityStatus.almostFull:
        return const Color(0xFFB45309);
      case ActivityStatus.registered:
        return const Color(0xFF1D4ED8);
      case ActivityStatus.closed:
        return const Color(0xFF64748B);
    }
  }

  Color get backgroundColor {
    switch (this) {
      case ActivityStatus.open:
        return const Color(0xFFECFDF5);
      case ActivityStatus.almostFull:
        return const Color(0xFFFFFBEB);
      case ActivityStatus.registered:
        return const Color(0xFFEFF6FF);
      case ActivityStatus.closed:
        return const Color(0xFFF1F5F9);
    }
  }

  Color get borderColor {
    switch (this) {
      case ActivityStatus.open:
        return const Color(0xFFA7F3D0);
      case ActivityStatus.almostFull:
        return const Color(0xFFFDE68A);
      case ActivityStatus.registered:
        return const Color(0xFFBFDBFE);
      case ActivityStatus.closed:
        return const Color(0xFFE2E8F0);
    }
  }
}

class Activity {
  const Activity({
    required this.id,
    required this.title,
    required this.dateLabel,
    required this.timeLabel,
    required this.location,
    required this.organizer,
    required this.description,
    required this.category,
    required this.registeredCount,
    required this.capacity,
    required this.hours,
    this.isRegistered = false,
    this.isClosed = false,
    this.iconOverride,
  });

  final String id;
  final String title;
  final String dateLabel;
  final String timeLabel;
  final String location;
  final String organizer;
  final String description;
  final ActivityCategory category;
  final int registeredCount;
  final int capacity;
  final int hours;
  final bool isRegistered;
  final bool isClosed;
  final IconData? iconOverride;

  IconData get icon => iconOverride ?? category.icon;

  double get fillRatio =>
      capacity == 0 ? 0 : (registeredCount / capacity).clamp(0.0, 1.0);

  ActivityStatus get status {
    if (isRegistered) return ActivityStatus.registered;
    if (isClosed || registeredCount >= capacity) return ActivityStatus.closed;
    if (fillRatio >= 0.8) return ActivityStatus.almostFull;
    return ActivityStatus.open;
  }

  Activity copyWith({
    int? registeredCount,
    bool? isRegistered,
    bool? isClosed,
  }) {
    return Activity(
      id: id,
      title: title,
      dateLabel: dateLabel,
      timeLabel: timeLabel,
      location: location,
      organizer: organizer,
      description: description,
      category: category,
      registeredCount: registeredCount ?? this.registeredCount,
      capacity: capacity,
      hours: hours,
      isRegistered: isRegistered ?? this.isRegistered,
      isClosed: isClosed ?? this.isClosed,
      iconOverride: iconOverride,
    );
  }
}
