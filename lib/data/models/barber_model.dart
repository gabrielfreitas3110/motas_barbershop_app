class BarberModel {
  final String id;
  final String userId;
  final String name;
  final String specialty;
  final String bio;
  final String? avatarUrl;
  final double rating;
  final int reviewCount;
  final int totalCuts;
  final List<String> serviceIds;
  final bool isAvailable;
  final List<String> workingDays;
  final String workingHoursStart;
  final String workingHoursEnd;

  const BarberModel({
    required this.id,
    required this.userId,
    required this.name,
    required this.specialty,
    required this.bio,
    this.avatarUrl,
    required this.rating,
    required this.reviewCount,
    required this.totalCuts,
    required this.serviceIds,
    this.isAvailable = true,
    required this.workingDays,
    required this.workingHoursStart,
    required this.workingHoursEnd,
  });

  String get initials {
    final parts = name.trim().split(' ');
    if (parts.length >= 2) {
      return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
    }
    return name.isNotEmpty ? name[0].toUpperCase() : '?';
  }

  BarberModel copyWith({
    String? id,
    String? userId,
    String? name,
    String? specialty,
    String? bio,
    String? avatarUrl,
    double? rating,
    int? reviewCount,
    int? totalCuts,
    List<String>? serviceIds,
    bool? isAvailable,
    List<String>? workingDays,
    String? workingHoursStart,
    String? workingHoursEnd,
  }) {
    return BarberModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      name: name ?? this.name,
      specialty: specialty ?? this.specialty,
      bio: bio ?? this.bio,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      rating: rating ?? this.rating,
      reviewCount: reviewCount ?? this.reviewCount,
      totalCuts: totalCuts ?? this.totalCuts,
      serviceIds: serviceIds ?? this.serviceIds,
      isAvailable: isAvailable ?? this.isAvailable,
      workingDays: workingDays ?? this.workingDays,
      workingHoursStart: workingHoursStart ?? this.workingHoursStart,
      workingHoursEnd: workingHoursEnd ?? this.workingHoursEnd,
    );
  }
}
