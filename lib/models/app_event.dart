class AppEvent {
  final String id;
  final String title;
  final String description;
  final DateTime dateTime;
  final String location;
  final String imamOrSpeaker;
  final String category;   // e.g. qiamullail, ceramah
  final bool isFeatured;   // show gold "Featured" tag
  final String imagePath;  // asset image path

  AppEvent({
    required this.id,
    required this.title,
    required this.description,
    required this.dateTime,
    required this.location,
    required this.imamOrSpeaker,
    required this.category,
    required this.isFeatured,
    required this.imagePath,
  });
}
