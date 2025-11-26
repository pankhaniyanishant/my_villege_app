class ContentModel {
  final String id;
  final String title;
  final String description;
  final String category; // 'education', 'health', 'agriculture', 'services', 'jobs', 'events'
  final String? contactInfo;
  final String? location;
  final DateTime createdAt;
  final DateTime? updatedAt;
  final String? imageUrl;
  final bool isActive;
  final Map<String, dynamic>? additionalInfo;

  ContentModel({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    this.contactInfo,
    this.location,
    required this.createdAt,
    this.updatedAt,
    this.imageUrl,
    this.isActive = true,
    this.additionalInfo,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'category': category,
      'contactInfo': contactInfo,
      'location': location,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
      'imageUrl': imageUrl,
      'isActive': isActive,
      'additionalInfo': additionalInfo,
    };
  }

  factory ContentModel.fromMap(Map<String, dynamic> map, String id) {
    return ContentModel(
      id: id,
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      category: map['category'] ?? '',
      contactInfo: map['contactInfo'],
      location: map['location'],
      createdAt: map['createdAt'] != null ? DateTime.parse(map['createdAt']) : DateTime.now(),
      updatedAt: map['updatedAt'] != null ? DateTime.parse(map['updatedAt']) : null,
      imageUrl: map['imageUrl'],
      isActive: map['isActive'] ?? true,
      additionalInfo: map['additionalInfo'],
    );
  }

  ContentModel copyWith({
    String? id,
    String? title,
    String? description,
    String? category,
    String? contactInfo,
    String? location,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? imageUrl,
    bool? isActive,
    Map<String, dynamic>? additionalInfo,
  }) {
    return ContentModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      contactInfo: contactInfo ?? this.contactInfo,
      location: location ?? this.location,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      imageUrl: imageUrl ?? this.imageUrl,
      isActive: isActive ?? this.isActive,
      additionalInfo: additionalInfo ?? this.additionalInfo,
    );
  }
}
