class UserProfile {
  int? id;
  String fullName;
  String username;
  String headline;
  String bio;
  String? profileImageUrl;
  String? websiteUrl;
  String location;
  int connections;
  int posts;
  int views;
  bool isOpenToWork;
  bool isVerified;
  String? topVoiceBadge;

  UserProfile({
    this.id,
    required this.fullName,
    required this.username,
    required this.headline,
    required this.bio,
    this.profileImageUrl,
    this.websiteUrl,
    required this.location,
    this.connections = 0,
    this.posts = 0,
    this.views = 0,
    this.isOpenToWork = false,
    this.isVerified = false,
    this.topVoiceBadge,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'fullName': fullName,
      'username': username,
      'headline': headline,
      'bio': bio,
      'profileImageUrl': profileImageUrl,
      'websiteUrl': websiteUrl,
      'location': location,
      'connections': connections,
      'posts': posts,
      'views': views,
      'isOpenToWork': isOpenToWork ? 1 : 0,
      'isVerified': isVerified ? 1 : 0,
      'topVoiceBadge': topVoiceBadge,
    };
  }

  factory UserProfile.fromMap(Map<String, dynamic> map) {
    return UserProfile(
      id: map['id'],
      fullName: map['fullName'],
      username: map['username'],
      headline: map['headline'],
      bio: map['bio'],
      profileImageUrl: map['profileImageUrl'],
      websiteUrl: map['websiteUrl'],
      location: map['location'],
      connections: map['connections'],
      posts: map['posts'],
      views: map['views'],
      isOpenToWork: map['isOpenToWork'] == 1,
      isVerified: map['isVerified'] == 1,
      topVoiceBadge: map['topVoiceBadge'],
    );
  }
}