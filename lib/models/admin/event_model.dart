class EventModel {
  final String id;
  final String title;
  final String description;
  final DateTime eventDate;
  final String? location;
  final String? organizerName;
  final String? organizerContact;
  final DateTime createdAt;
  final DateTime? updatedAt;
  final String? imageUrl;
  final bool isActive;

  EventModel({
    required this.id,
    required this.title,
    required this.description,
    required this.eventDate,
    this.location,
    this.organizerName,
    this.organizerContact,
    required this.createdAt,
    this.updatedAt,
    this.imageUrl,
    this.isActive = true,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'eventDate': eventDate.toIso8601String(),
      'location': location,
      'organizerName': organizerName,
      'organizerContact': organizerContact,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
      'imageUrl': imageUrl,
      'isActive': isActive,
    };
  }

  factory EventModel.fromMap(Map<String, dynamic> map, String id) {
    return EventModel(
      id: id,
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      eventDate: map['eventDate'] != null ? DateTime.parse(map['eventDate']) : DateTime.now(),
      location: map['location'],
      organizerName: map['organizerName'],
      organizerContact: map['organizerContact'],
      createdAt: map['createdAt'] != null ? DateTime.parse(map['createdAt']) : DateTime.now(),
      updatedAt: map['updatedAt'] != null ? DateTime.parse(map['updatedAt']) : null,
      imageUrl: map['imageUrl'],
      isActive: map['isActive'] ?? true,
    );
  }

  EventModel copyWith({
    String? id,
    String? title,
    String? description,
    DateTime? eventDate,
    String? location,
    String? organizerName,
    String? organizerContact,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? imageUrl,
    bool? isActive,
  }) {
    return EventModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      eventDate: eventDate ?? this.eventDate,
      location: location ?? this.location,
      organizerName: organizerName ?? this.organizerName,
      organizerContact: organizerContact ?? this.organizerContact,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      imageUrl: imageUrl ?? this.imageUrl,
      isActive: isActive ?? this.isActive,
    );
  }
}
