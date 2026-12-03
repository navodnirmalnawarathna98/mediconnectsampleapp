class Doctor {
  final String id;
  final String name;
  final String specializationId;
  final String specialization;
  final String qualification;
  final int experienceYears;
  final double rating;
  final int reviewCount;
  final String hospitalId;
  final String hospitalName;
  final String city;
  final String address;
  final int consultationFeeLkr;
  final List<String> consultationTypes;
  final List<String> languages;
  final List<String> availableDays;
  final String image;
  final bool isAvailable;

  Doctor({
    required this.id,
    required this.name,
    required this.specializationId,
    required this.specialization,
    required this.qualification,
    required this.experienceYears,
    required this.rating,
    required this.reviewCount,
    required this.hospitalId,
    required this.hospitalName,
    required this.city,
    required this.address,
    required this.consultationFeeLkr,
    required this.consultationTypes,
    required this.languages,
    required this.availableDays,
    required this.image,
    required this.isAvailable,
  });

  // Convert JSON data into a Doctor object.
  factory Doctor.fromJson(Map<String, dynamic> json) {
    return Doctor(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      specializationId: json['specialization_id'] ?? '',
      specialization: json['specialization'] ?? '',
      qualification: json['qualification'] ?? '',
      experienceYears: (json['experience_years'] as num?)?.toInt() ?? 0,
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      reviewCount: (json['review_count'] as num?)?.toInt() ?? 0,
      hospitalId: json['hospital_id'] ?? '',
      hospitalName: json['hospital_name'] ?? '',
      city: json['city'] ?? '',
      address: json['address'] ?? '',
      consultationFeeLkr:
      (json['consultation_fee_lkr'] as num?)?.toInt() ?? 0,
      consultationTypes:
      List<String>.from(json['consultation_types'] ?? []),
      languages: List<String>.from(json['languages'] ?? []),
      availableDays: List<String>.from(json['available_days'] ?? []),
      image: json['image'] ?? '',
      isAvailable: json['is_available'] ?? false,
    );
  }

  // Convert a Doctor object back into JSON format.
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'specialization_id': specializationId,
      'specialization': specialization,
      'qualification': qualification,
      'experience_years': experienceYears,
      'rating': rating,
      'review_count': reviewCount,
      'hospital_id': hospitalId,
      'hospital_name': hospitalName,
      'city': city,
      'address': address,
      'consultation_fee_lkr': consultationFeeLkr,
      'consultation_types': consultationTypes,
      'languages': languages,
      'available_days': availableDays,
      'image': image,
      'is_available': isAvailable,
    };
  }
}