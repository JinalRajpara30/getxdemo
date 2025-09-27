class UserModel {
  final String login;
  final int id;
  final String avatarUrl;
  final String? name;
  final String? bio;
  final int? followers;
  final int? following;
  final int? publicRepos;
  final String htmlUrl;

  const UserModel({
    required this.login,
    required this.id,
    required this.avatarUrl,
    required this.htmlUrl,
    this.name,
    this.bio,
    this.followers,
    this.following,
    this.publicRepos,
  });

  factory UserModel.fromSearchJson(Map<String, dynamic> json) {
    return UserModel(
      login: json['login'] as String? ?? '',
      id: json['id'] as int? ?? 0,
      avatarUrl: json['avatar_url'] as String? ?? '',
      htmlUrl: json['html_url'] as String? ?? '',
    );
  }

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      login: json['login'] as String? ?? '',
      id: json['id'] as int? ?? 0,
      avatarUrl: json['avatar_url'] as String? ?? '',
      htmlUrl: json['html_url'] as String? ?? '',
      name: json['name'] as String?,
      bio: json['bio'] as String?,
      followers: json['followers'] as int?,
      following: json['following'] as int?,
      publicRepos: json['public_repos'] as int?,
    );
  }
}


